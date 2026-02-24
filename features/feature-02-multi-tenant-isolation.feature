Feature: Multi-tenant isolation
  A user can only access resources inside their own organization.

  Background:
    Given a dentist user "dentist_a" exists in org "org_a"
    And a dentist user "dentist_b" exists in org "org_b"
    And "dentist_a" has created a case "case_a" for patient "patient_001" in org "org_a"
    And "dentist_a" has uploaded a "PDF" file to case "case_a"

  @R-03 @S-03 @negative @security @smoke
  Scenario: User from another org cannot read a case
    When I authenticate as "dentist_b"
    And I request case "case_a"
    Then the response status should be 403

  @R-04 @S-04 @negative @security
  Scenario: User from another org cannot list files of a case
    When I authenticate as "dentist_b"
    And I list files for case "case_a"
    Then the response status should be 403