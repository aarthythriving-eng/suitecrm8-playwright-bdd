@cases
Feature: SuiteCRM 8 Support Cases Management
  As a support engineer
  I want to log and resolve customer Support Cases
  So that client issues are tracked through closure

  Background:
    Given I am logged into SuiteCRM 8 as "will"

  @regression @positive @TC_CASE_001
  Scenario: Create a Support Case linked to an Account
    Given an Account named "QA_Acme_Corp" exists in SuiteCRM 8
    When I navigate to the "Cases" module
    And I open the Create Case form
    And I fill Case Subject "QA_Login_Issue", Priority "High", and Status "New"
    And I link the Case to Account "QA_Acme_Corp"
    And I save the record
    Then the Case detail view should display "QA_Login_Issue"
    And the Case Status should be "New"

  @regression @positive @TC_CASE_002
  Scenario: Update Support Case lifecycle from New to Closed
    Given a Case named "QA_Login_Issue" exists
    When I open the Case "QA_Login_Issue"
    And I switch to edit mode
    And I update Case Status to "Closed" with Resolution "Cleared cache and verified"
    And I save the record
    Then the Case Status should be "Closed"