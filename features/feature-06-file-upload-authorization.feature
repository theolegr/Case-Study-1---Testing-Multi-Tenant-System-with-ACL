Feature: File upload authorization
  Only users with canCreate on the case can upload files.

  Background:
    Given a dentist user "dentist_a" exists in org "org_a"
    And an assistant user "assistant_a" exists in org "org_a"
    And "dentist_a" has created a case "case_a" for patient "patient_001"

  @R-15 @S-15 @functional @smoke
  Scenario: Dentist uploads a file successfully
    When I authenticate as "dentist_a"
    And I upload a "PDF" file to case "case_a"
    Then the response status should be 201
    And the file metadata should include fileType "PDF"
    And the file metadata should include uploadedBy "dentist_a"

  @R-16 @S-16 @negative @auth
  Scenario: Assistant cannot upload a file
    When I authenticate as "assistant_a"
    And I upload a "PDF" file to case "case_a"
    Then the response status should be 403