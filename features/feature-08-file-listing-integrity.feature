Feature: File listing and integrity
  A user must have canRead on the case to list its files.
  The file listing endpoint must only return files that belong to the requested case.

  Background:
    Given a dentist user "dentist_a" exists in org "org_a"
    And an assistant user "assistant_a" exists in org "org_a"
    And "dentist_a" has created a case "case_a" for patient "patient_001"
    And "dentist_a" has created a case "case_b" for patient "patient_002"
    And "dentist_a" has uploaded a "PDF" file to case "case_a"
    And "dentist_a" has uploaded a "DICOM" file to case "case_b"

  @R-19 @S-19.1 @functional @smoke
  Scenario: Dentist can list files
    When I authenticate as "dentist_a"
    And I list files for case "case_a"
    Then the response status should be 200
    And the response should include at least 1 file

  @R-19 @S-19.2 @functional @regression
  Scenario: Assistant can list files (read-only)
    When I authenticate as "assistant_a"
    And I list files for case "case_a"
    Then the response status should be 200

  @R-20 @S-20 @negative @auth
  Scenario: User in same org but not in ACL cannot list files
    Given a user "user_x" exists in org "org_a"
    When I authenticate as "user_x"
    And I list files for case "case_a"
    Then the response status should be 403

  @R-21 @S-21 @functional @regression
  Scenario: Files returned all have caseId equal to the requested case
    When I authenticate as "dentist_a"
    And I list files for case "case_a"
    Then the response status should be 200
    And every returned file should have caseId "case_a"
    And no returned file should have caseId "case_b"