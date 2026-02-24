Feature: Case read access via ACL
  A user must have canRead permission on the case to view it.

  Background:
    Given a dentist user "dentist_a" exists in org "org_a"
    And an assistant user "assistant_a" exists in org "org_a"
    And a dentist user "dentist_a" has created a case "case_a" for patient "patient_001"
    And "assistant_a" has read-only access to "case_a"

  @R-09 @S-09 @functional @regression
  Scenario: Assistant can read the case by default
    When I authenticate as "assistant_a"
    And I request case "case_a"
    Then the response status should be 200

  @R-10 @S-10 @negative @auth
  Scenario: User in same org but not in ACL cannot read the case
    Given a user "user_x" exists in org "org_a"
    When I authenticate as "user_x"
    And I request case "case_a"
    Then the response status should be 403