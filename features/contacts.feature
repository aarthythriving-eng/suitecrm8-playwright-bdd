@contacts
Feature: SuiteCRM 8 Contacts Management
  As a CRM user
  I want to manage Contacts and link them to Accounts
  So that I can track key stakeholders per company

  Background:
    Given I am logged into SuiteCRM 8 as "will"

  @smoke @e2e @positive @TC_CONT_001
  Scenario: Create a Contact and associate it with an Account
    Given an Account named "QA_Acme_Corp" exists in SuiteCRM 8
    When I navigate to the "Contacts" module
    And I open the Create Contact form
    And I fill Contact First Name "QA_John", Last Name "Doe", and Email "john.doe@acme.test"
    And I link the Contact to Account "QA_Acme_Corp"
    And I save the record
    Then the Contact detail view should display "QA_John Doe"
    And the linked Account should be "QA_Acme_Corp"

  @regression @negative @TC_CONT_002
  Scenario: Invalid email format triggers validation error on Contact form
    When I navigate to the "Contacts" module
    And I open the Create Contact form
    And I fill Contact First Name "QA_Bad", Last Name "Email", and Email "not-an-email"
    And I save the record
    Then an invalid email validation error should appear
    And the record should not be saved

  @regression @positive @TC_CONT_003
  Scenario: Edit and delete a Contact
    Given a Contact named "QA_John Doe" exists
    When I open the Contact "QA_John Doe"
    And I switch to edit mode
    And I update Contact Office Phone to "555-0222"
    And I save the record
    Then the Contact Office Phone should be "555-0222"
    When I delete the record and confirm deletion
    And I filter the Contacts list by "QA_John Doe"
    Then "QA_John Doe" should not appear in the Contacts list