Feature: case permission management
  Permissions can be updated only by users with canUpdate on the case.
  ACL updates must remain within the same organization and preserve ownership safeguards.

  Background:
    Given a dentist user "dentist_a" exists in org "org_a"
    And an assistant user "assistant_a" exists in org "org_a"
    And a dentist user "dentist_b" exists in org "org_b"
    And "dentist_a" has created a case "case_a" for patient "patient_001" in org "org_a"
    And "assistant_a" has read-only access to "case_a"

  @R-22 @S-22 @negative @validation @regression
  Scenario: Cross-org user cannot be added to ACL (validation)
    When I authenticate as "dentist_a"
    And I update ACL of case "case_a" to grant "dentist_b" read-only access
    Then the response status should be 400

  @R-23 @S-23.1 @negative @auth
  Scenario: Read-only user cannot update ACL
    When I authenticate as "assistant_a"
    And I update ACL of case "case_a" to add a new permission entry
    Then the response status should be 403

  @R-23 @S-23.2 @functional
  Scenario: User with update access can update ACL
    When I authenticate as "dentist_a"
    And I update ACL of case "case_a" to grant "assistant_a" update access
    Then the response status should be 200
    And the case ACL should grant "assistant_a" update access

  @R-24 @S-24 @negative @validation @regression
  Scenario: Owner cannot remove their own access safeguards
    When I authenticate as "dentist_a"
    And I update ACL of case "case_a" to remove all permissions for "dentist_a"
    Then the response status should be 400