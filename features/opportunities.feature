@opportunities
Feature: SuiteCRM 8 Opportunities Pipeline Management
  As a sales manager
  I want to create and progress Opportunities linked to Accounts
  So that I can forecast revenue accurately

  Background:
    Given I am logged into SuiteCRM 8 as "will"

  @smoke @e2e @positive @TC_OPP_001
  Scenario: Create an Opportunity linked to an Account
    Given an Account named "QA_Acme_Corp" exists in SuiteCRM 8
    When I navigate to the "Opportunities" module
    And I open the Create Opportunity form
    And I fill Opportunity Name "QA_Cloud_License", Amount "12000", Sales Stage "Prospecting", and a valid future Close Date
    And I link the Opportunity to Account "QA_Acme_Corp"
    And I save the record
    Then the Opportunity detail view should display "QA_Cloud_License"
    And the Opportunity Sales Stage should be "Prospecting"

  @regression @positive @ddt @TC_OPP_002
  Scenario Outline: Update Opportunity Sales Stage across pipeline stages
    Given an Opportunity named "QA_Cloud_License" exists
    When I open the Opportunity "QA_Cloud_License"
    And I switch to edit mode
    And I update Sales Stage to "<salesStage>"
    And I save the record
    Then the Opportunity Sales Stage should be "<salesStage>"

    Examples:
      | salesStage           |
      | Qualification        |
      | Proposal/Price Quote |
      | Closed Won           |

  @regression @negative @TC_OPP_003
  Scenario: Validation error when mandatory Opportunity fields are missing
    When I navigate to the "Opportunities" module
    And I open the Create Opportunity form
    And I leave Opportunity Name and Close Date blank
    And I save the record
    Then required field validation errors should appear on Opportunity form
    And the record should not be saved