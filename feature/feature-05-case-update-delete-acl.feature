Feature: Case update and delete permissions
  A user must have canUpdate to modify a case and canDelete to delete a case.

  Background:
    Given a dentist user "dentist_a" exists in org "org_a"
    And an assistant user "assistant_a" exists in org "org_a"
    And "dentist_a" has created a case "case_a" for patient "patient_001"

  @R-11 @S-11 @functional @regression
  Scenario: Dentist can update a case
    When I authenticate as "dentist_a"
    And I update case "case_a" patientId to "patient_002"
    Then the response status should be 200
    And the case should have patientId "patient_002"

  @R-12 @S-12 @negative @auth
  Scenario: Assistant cannot update a case
    When I authenticate as "assistant_a"
    And I update case "case_a" patientId to "patient_002"
    Then the response status should be 403

  @R-13 @S-13 @functional @regression
  Scenario: Dentist can delete a case
    When I authenticate as "dentist_a"
    And I delete case "case_a"
    Then the response status should be 204

  @R-14 @S-14 @negative @auth
  Scenario: Assistant cannot delete a case
    When I authenticate as "assistant_a"
    And I delete case "case_a"
    Then the response status should be 403