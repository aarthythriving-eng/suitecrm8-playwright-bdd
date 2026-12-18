@auth
Feature: SuiteCRM 8 Authentication and Session Security
  As a SuiteCRM user
  I want to securely log in and log out of the application
  So that my CRM workspace and customer data remain protected

  @smoke @positive @TC_AUTH_001
  Scenario: Successful login with valid credentials
    Given I am on the SuiteCRM 8 login page
    When I enter username "will" and password "will"
    And I click the login button
    Then I should be redirected to the SuiteCRM 8 home dashboard
    And I should see the user profile menu

  @regression @negative @ddt @TC_AUTH_002
  Scenario Outline: Login fails with invalid credentials
    Given I am on the SuiteCRM 8 login page
    When I enter username "<username>" and password "<password>"
    And I click the login button
    Then I should see an authentication error message
    And I should remain on the login page

    Examples:
      | username    | password  |
      | will        | wrongpass |
      | invalidUser | will      |
      | wrongUser   | wrongPass |

  @regression @negative @TC_AUTH_003
  Scenario Outline: Login validation when username or password is blank
    Given I am on the SuiteCRM 8 login page
    When I enter username "<username>" and password "<password>"
    And I click the login button
    Then I should see a required credential validation message
    And I should remain on the login page

    Examples:
      | username | password |
      |          | will     |
      | will     |          |
      |          |          |

  @smoke @positive @TC_AUTH_004
  Scenario: Secure logout redirects to login page
    Given I am logged into SuiteCRM 8 as "will"
    When I open the user profile menu and click Logout
    Then I should be redirected to the SuiteCRM 8 login page

  @regression @security @TC_AUTH_005
  Scenario: Unauthenticated user cannot access internal module URLs directly
    Given I have an unauthenticated browser session
    When I navigate directly to the internal Leads URL
    Then I should be redirected to the SuiteCRM 8 login page