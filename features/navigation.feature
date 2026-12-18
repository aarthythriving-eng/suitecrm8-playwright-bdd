@navigation
Feature: SuiteCRM 8 Dashboard, Navigation, and Global Search
  As a logged-in SuiteCRM user
  I want to navigate modules and search records quickly
  So that I can work efficiently across CRM entities

  Background:
    Given I am logged into SuiteCRM 8 as "will"

  @smoke @positive @TC_NAV_001
  Scenario: Home dashboard loads and navigation modules are accessible
    Then the Home dashboard dashlets should be visible
    And the navigation menu should display "Leads", "Accounts", "Contacts", and "Opportunities"

  @regression @positive @TC_NAV_002
  Scenario: Global Search returns matching CRM records
    Given an Account named "QA_Acme_Corp" exists in SuiteCRM 8
    When I search globally for "QA_Acme_Corp"
    Then the global search results should display "QA_Acme_Corp"

  @regression @ui @TC_NAV_003
  Scenario: Quick Create menu opens creation form
    When I open the Quick Create menu
    And I select "Create Lead" from Quick Create
    Then the Create Lead form should be displayed