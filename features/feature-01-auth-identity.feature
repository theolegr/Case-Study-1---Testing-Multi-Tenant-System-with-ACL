Feature: Authentication and user identity
  As a user of the platform
  I want my identity (userId, orgId, role) to be derived from the bearer token
  So that requests are authorized consistently

  @R-01 @S-01.1 @functional @smoke
  Scenario: Dentist logs in successfully
    Given a dentist user exists in org "org_a"
    When I authenticate as that dentist
    Then I receive a bearer token
    And my identity contains userId, orgId "org_a", and role "dentist"

  @R-01 @S-01.2 @functional @regression
  Scenario: Assistant logs in successfully
    Given an assistant user exists in org "org_a"
    When I authenticate as that assistant
    Then I receive a bearer token
    And my identity contains userId, orgId "org_a", and role "assistant"

  @R-02 @S-02 @negative @auth @smoke
  Scenario: Request without token is rejected
    Given I have no bearer token
    When I request my current user context
    Then the response status should be 401
    