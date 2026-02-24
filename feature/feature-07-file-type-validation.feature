Feature: File type validation
  Only STL, DICOM, and PDF are supported.

  Background:
    Given a dentist user "dentist_a" exists in org "org_a"
    And "dentist_a" has created a case "case_a" for patient "patient_001"

  @R-17 @S-17 @functional @regression
  Scenario Outline: Supported file types are accepted
    When I authenticate as "dentist_a"
    And I upload a "<fileType>" file to case "case_a"
    Then the response status should be 201
    And the file metadata should include fileType "<fileType>"

    Examples:
      | fileType |
      | STL      |
      | DICOM    |
      | PDF      |

  @R-18 @S-18 @negative @validation @regression
  Scenario: Unsupported file type is rejected
    When I authenticate as "dentist_a"
    And I upload a "TXT" file to case "case_a"
    Then the response status should be 400