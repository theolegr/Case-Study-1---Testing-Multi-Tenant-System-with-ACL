# Requirements Matrix — Requirements → BDD Scenarios

This matrix maps core rules and risks to BDD scenarios and test types.

| BDD Feature | Req ID | Requirement (Rule) | Risk covered | Scenario ID | Scenario title | Expected result | Test type |
|---|---|---|---|---|---|---|---|
| Auth & Identity | R-01 | Identity (userId, orgId, role) is derived from bearer token | Auth bypass / inconsistent auth | S-01.1 | Dentist logs in successfully | 200 + token + correct identity | Functional |
|  |  |  |  | S-01.2 | Assistant logs in successfully | 200 + token + correct identity | Functional |
| Auth & Identity | R-02 | Requests without token are rejected | Unauthorized access | S-02 | Request without token is rejected | 401 | Negative/Auth |
| Multi-Tenant Isolation | R-03 | Org boundary is enforced for case access | Tenant boundary weakness | S-03 | User from another org cannot read case | 403 | Negative/Security |
| Multi-Tenant Isolation | R-04 | Users cannot access cases outside their org | Data leakage (ePHI) | S-04 | User from another org cannot list files | 403 | Negative/Security |
| Case Creation & Default ACL | R-05 | Only dentists can create cases | Role abuse | S-05 | Dentist creates case | 201 + case created | Functional |
| Case Creation & Default ACL | R-06 | Case creation auto-applies ACL: dentist full CRUD | Broken default ACL | S-06 | Default permissions grant dentist full CRUD | 200 + Dentist has CRUD true | Functional |
| Case Creation & Default ACL | R-07 | Case creation auto-applies ACL: assistant read-only | Over-permission assistant | S-07 | Default permissions grant assistant read-only access | 200 + Assistant only canRead true | Functional |
| Case Creation & Default ACL | R-08 | Assistants cannot create cases | Privilege escalation | S-08 | Assistant cannot create a case | 403 | Negative/Auth |
| Case Read Access | R-09 | Must have canRead to GET a case | IDOR / ACL bypass | S-09 | Assistant can read case by default | 200 | Functional |
| Case Read Access | R-10 | Same-org user not in ACL cannot read case | Unauthorized internal access | S-10 | Non-ACL user cannot read case | 403 | Negative/Auth |
| Case Update/Delete | R-11 | Must have canUpdate to PATCH a case | Unauthorized modifications | S-11 | Dentist can update case | 200 + updated fields | Functional |
| Case Update/Delete | R-12 | Assistant cannot update a case (no canUpdate) | Privilege escalation | S-12 | Assistant cannot update case | 403 | Negative/Auth |
| Case Update/Delete | R-13 | Must have canDelete to DELETE a case | Unauthorized deletion | S-13 | Dentist can delete case | 204 | Functional |
| Case Update/Delete | R-14 | Assistant cannot delete case (no canDelete) | Privilege escalation | S-14 | Assistant cannot delete case | 403 | Negative/Auth |
| File Upload Auth | R-15 | Only users with canCreate can upload files | Unauthorized uploads | S-15 | Dentist uploads file successfully | 201 + metadata stored | Functional |
| File Upload Auth | R-16 | Assistant cannot upload files (read-only) | Privilege escalation | S-16 | Assistant cannot upload file | 403 | Negative/Auth |
| File Type Validation | R-17 | Supported file types: STL/DICOM/PDF only | Wrong content, instability | S-17 | Supported file types accepted | 201 | Functional |
| File Type Validation | R-18 | Unsupported file type is rejected | Incorrect validation | S-18 | Unsupported file type rejected | 400 | Negative/Validation |
| File Listing & Integrity | R-19 | Must have canRead to list files for a case | Data exposure | S-19.1 | Dentist can list files | 200 + files returned | Functional |
|  |  |  |  | S-19.2 | Assistant can list files | 200 | Functional |
| File Listing & Integrity | R-20 | Same-org user not in ACL cannot list files | Unauthorized internal access | S-20 | Non-ACL user cannot list files | 403 | Negative/Auth |
| File Listing & Integrity | R-21 | Listed files must reference the requested caseId | Data integrity | S-21 | Files returned all have caseId equal to the requested case | 200 + all match | Functional |
| Case ACL Management (Integrity) | R-22 | Only users from same org can appear in case ACL | Cross-tenant permission leak | S-22 | Cannot add cross-org user in ACL | 400 | Negative/Validation |
| Case ACL Management (Integrity) | R-23 | Only users with canUpdate on the case can update ACL | Privilege escalation | S-23.1 | User without update access cannot update ACL | 403 | Negative/Auth |
|  |  |  |  | S-23.2 | User with update access can update ACL | 200 + ACL updated | Functional |
| Case ACL Management (Integrity) | R-24 | Cannot remove owner’s full access (owner must remain full CRUD) | Lockout | S-24 | Owner cannot remove their own access safeguards | 400 | Negative/Validation |