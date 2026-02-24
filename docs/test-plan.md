# Test Plan — Multi-Tenant Case & File Storage API (Simplified)

## Scope
This test plan covers the backend API that allows users within an organization to:
- Create and manage **Cases**
- Upload and list **Files** (STL, DICOM, PDF) under each Case

The system is **multi-tenant** (each user belongs to exactly one org) and enforces **case-level ACL permissions** (CRUD flags per userId).  
Default behavior: when a **dentist** creates a case, they receive **full CRUD**, and their **assistant** is automatically granted **read-only** access.

Testing focuses on:
- Core flows (case CRUD, file upload/listing)
- Authorization boundaries (org isolation + ACL enforcement)
- Negative and edge cases

## Risks
High-risk areas covered by this plan:
- **Unauthorized access / data leakage across organizations** (tenant isolation failures)
- **ACL misconfiguration** allowing assistants (read-only) to upload/modify/delete or change permissions
- **Broken authorization checks on non-happy paths** (IDOR, guessing caseId/fileId)
- **Incorrect fileType validation** (accepting unsupported types, inconsistent handling)
- **Data integrity issues** (files linked to wrong case, missing/incorrect metadata, orphaned records)

## Test Types

### 1) API Functional Tests (Primary)
- Case creation assigns correct default permissions (dentist full CRUD, assistant read-only)
- Case CRUD allowed/denied correctly based on ACL flags
- File upload allowed only for users with `canCreate`
- File listing allowed only for users with `canRead`
- File type validation: accepts only STL/DICOM/PDF; rejects others with 400
- Data integrity checks (required fields present, metadata consistent)

### 2) Authorization & Security Tests (Negative-First)
- Cross-org access attempts → 403
- Assistant attempts restricted actions (upload, update, delete, modify permissions) → 403
- Same-org user not in ACL → 403
> Note: this is functional security (access-control correctness), not penetration testing.

### 3) Exploratory / Edge Case Testing
- Missing auth token / expired token behavior → 401
- Large file uploads (within reasonable limits), empty file, corrupted payload
- Duplicate uploads behavior defined (allowed or blocked, but consistent)

## Out-of-Scope
- Frontend/UI testing (no web app flows)
- Performance/load testing (k6/JMeter), soak testing, scalability benchmarking
- Security pen-testing beyond authorization checks (no OWASP full suite, no fuzzing)
- Audit logging, lifecycle states (draft/active/archived), advanced workflows
- Data retention policies, encryption at rest/in transit implementation details
- Third-party integrations (S3 presigned URLs, external DICOM services)
- Full regulatory documentation packages (traceability matrices, validation packages) beyond this portfolio demo