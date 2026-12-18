@accounts
Feature: SuiteCRM 8 Accounts Management
  As a CRM user
  I want to create, search, and update customer Accounts
  So that all company records stay accurate

  Background:
    Given I am logged into SuiteCRM 8 as "will"

  @smoke @positive @TC_ACCT_001
  Scenario: Create a new Account with Industry and Phone
    When I navigate to the "Accounts" module
    And I open the Create Account form
    And I fill Account Name "QA_Acme_Corp", Industry "Technology", and Office Phone "555-0100"
    And I save the record
    Then the Account detail view should display "QA_Acme_Corp"
    And the Account Industry should be "Technology"

  @regression @positive @ddt @TC_ACCT_002
  Scenario Outline: Create multiple Accounts from dataset
    When I navigate to the "Accounts" module
    And I open the Create Account form
    And I fill Account Name "<accountName>", Industry "<industry>", and Office Phone "<phone>"
    And I save the record
    Then the Account detail view should display "<accountName>"
    And the Account Industry should be "<industry>"

    Examples:
      | accountName | industry   | phone    |
      | QA_FinTech  | Finance    | 555-0201 |
      | QA_MedCare  | Healthcare | 555-0202 |

  @regression @negative @TC_ACCT_003
  Scenario: Validation error when Account Name is blank
    When I navigate to the "Accounts" module
    And I open the Create Account form
    And I leave Account Name blank
    And I save the record
    Then a required field validation error should appear for Account Name
    And the record should not be saved

  @regression @positive @TC_ACCT_004
  Scenario: Filter and edit an existing Account
    Given an Account named "QA_Acme_Corp" exists in SuiteCRM 8
    When I navigate to the "Accounts" module
    And I filter the Accounts list by "QA_Acme_Corp"
    And I open the Account "QA_Acme_Corp"
    And I switch to edit mode
    And I update Account Website to "https://qa-acme.test"
    And I save the record
    Then the Account Website should contain "qa-acme.test"