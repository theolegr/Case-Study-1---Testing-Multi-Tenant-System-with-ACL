Feature: Case creation and default ACL
  Only dentists can create cases.
  On case creation, default permissions are applied:
  - creator dentist gets full CRUD
  - assistant gets read-only

  Background:
    Given a dentist user "dentist_a" exists in org "org_a"
    And an assistant user "assistant_a" exists in org "org_a"

  @R-05 @S-05 @functional @smoke
  Scenario: Dentist can create a case
    When I authenticate as "dentist_a"
    And I create a case for patient "patient_001"
    Then the response status should be 201
    And the created case should belong to org "org_a"

  @R-06 @S-06 @functional @regression
  Scenario: Default permissions grant dentist full CRUD
    Given "dentist_a" has created a case "case_a" for patient "patient_001" in org "org_a"
    When I authenticate as "dentist_a"
    And I request case "case_a"
    Then the response status should be 200
    And the case ACL should grant "dentist_a" full CRUD

  @R-07 @S-07 @functional @regression
  Scenario: Default permissions grant assistant read-only access
    Given "dentist_a" has created a case "case_a" for patient "patient_001" in org "org_a"
    When I authenticate as "assistant_a"
    And I request case "case_a"
    Then the response status should be 200
    And the case ACL should grant "assistant_a" read-only access

  @R-08 @S-08 @negative @auth
  Scenario: Assistant cannot create a case
    When I authenticate as "assistant_a"
    And I create a case for patient "patient_001"
    Then the response status should be 403