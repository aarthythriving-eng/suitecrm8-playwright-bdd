@leads
Feature: SuiteCRM 8 Leads Management
  As a sales representative
  I want to create, search, edit, convert, and delete Leads
  So that I can qualify prospects and turn them into customers

  Background:
    Given I am logged into SuiteCRM 8 as "will"

  @smoke @positive @TC_LEAD_001
  Scenario: Create a new Lead with mandatory fields only
    When I navigate to the "Leads" module
    And I open the Create Lead form
    And I enter Lead Last Name "QA_Lead_Alpha"
    And I save the record
    Then the Lead detail view should display "QA_Lead_Alpha"

  @regression @positive @ddt @TC_LEAD_002
  Scenario Outline: Create multiple Leads with varied Status and Lead Source
    When I navigate to the "Leads" module
    And I open the Create Lead form
    And I fill Lead details with First Name "<firstName>", Last Name "<lastName>", Email "<email>", Status "<status>", and Lead Source "<source>"
    And I save the record
    Then the Lead detail view should display "<firstName> <lastName>"
    And the Lead Status should be "<status>"
    And the Lead Source should be "<source>"

    Examples:
      | firstName | lastName  | email              | status     | source    |
      | Alex      | QA_Mercer | alex@qa-test.com   | New        | Web Site  |
      | Priya     | QA_Nair   | priya@qa-test.com  | In Process | Cold Call |

  @regression @negative @TC_LEAD_003
  Scenario: Validation error when creating a Lead without mandatory Last Name
    When I navigate to the "Leads" module
    And I open the Create Lead form
    And I enter Lead First Name "QA_NoLast"
    And I leave Lead Last Name blank
    And I save the record
    Then a required field validation error should appear for Last Name
    And the record should not be saved

  @regression @positive @TC_LEAD_004
  Scenario: Search for an existing Lead by Last Name
    Given a Lead with Last Name "QA_Lead_Alpha" exists
    When I navigate to the "Leads" module
    And I filter the Leads list by "QA_Lead_Alpha"
    Then the list should display a Lead matching "QA_Lead_Alpha"

  @regression @positive @TC_LEAD_005
  Scenario: Edit an existing Lead status and phone number
    Given a Lead with Last Name "QA_Lead_Alpha" exists
    When I open the Lead "QA_Lead_Alpha"
    And I switch to edit mode
    And I update Lead Status to "In Process" and Office Phone to "555-0199"
    And I save the record
    Then the Lead Status should be "In Process"
    And the Lead Office Phone should be "555-0199"

  @smoke @e2e @positive @TC_LEAD_006
  Scenario: Convert a Lead into Contact, Account, and Opportunity
    Given a Lead with Last Name "QA_Convert_Lead" exists
    When I open the Lead "QA_Convert_Lead"
    And I choose "Convert Lead" from Actions
    And I enable creating Contact, Account "QA_Convert_Corp", and Opportunity "QA_Deal_01" with Amount "5000"
    And I confirm the Lead conversion
    Then the Lead Status should be "Converted"
    And the linked Account "QA_Convert_Corp" should be created
    And the linked Opportunity "QA_Deal_01" should be created

  @regression @positive @TC_LEAD_007
  Scenario: Delete an existing Lead
    Given a Lead with Last Name "QA_Lead_Alpha" exists
    When I open the Lead "QA_Lead_Alpha"
    And I delete the record and confirm deletion
    And I filter the Leads list by "QA_Lead_Alpha"
    Then "QA_Lead_Alpha" should not appear in the Leads list