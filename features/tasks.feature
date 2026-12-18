@tasks
Feature: SuiteCRM 8 Activities - Tasks Management
  As a CRM user
  I want to create and complete follow-up Tasks
  So that customer follow-ups are never missed

  Background:
    Given I am logged into SuiteCRM 8 as "will"

  @regression @positive @TC_TASK_001
  Scenario: Create a new Task with Subject, Priority, and Status
    When I navigate to the "Tasks" module
    And I open the Create Task form
    And I fill Task Subject "QA_Followup_Call", Priority "High", and Status "Not Started"
    And I save the record
    Then the Task detail view should display "QA_Followup_Call"
    And the Task Status should be "Not Started"

  @regression @positive @TC_TASK_002
  Scenario: Update Task Status from Not Started to Completed
    Given a Task named "QA_Followup_Call" exists
    When I open the Task "QA_Followup_Call"
    And I switch to edit mode
    And I update Task Status to "Completed"
    And I save the record
    Then the Task Status should be "Completed"