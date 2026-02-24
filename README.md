# Case Study #1 — Testing a Multi-Tenant Backend with Case-Level ACL

## Disclaimer
This is a simplified, fictionalized case study inspired by real-world regulated medical cloud systems I worked with.
It contains **no proprietary architecture, code, data, screenshots, or internal documentation**.
All endpoints, rules, and examples are created for demonstration purposes.

## What this is
A QA-focused backend testing portfolio project for a multi-tenant system:
- **Model:** Organization → Case → Files (STL / DICOM / PDF)
- **Roles:** Dentist / Assistant
- **Authorization:** Case-level ACL (CRUD flags per userId)
- **Key risk:** tenant isolation + RBAC/ACL correctness

## What this demonstrates
- Risk-driven test design for **multi-tenant isolation** and **ACL/RBAC**
- Strong negative testing (403 vs 400 boundaries)
- Traceability from requirements → BDD scenarios → automated checks
- CLI execution (Newman) suitable for CI pipelines

## Notion page link
https://telling-edge-8d5.notion.site/Testing-Multi-Tenant-API-system-with-ACL-3076bc71adf780acb77ee339d20542dd?source=copy_link

## Repository structure
- `features/` — Gherkin feature files (requirements-as-spec)
- `postman/` — Postman collections + environment (mock-backed)
- `newman/` — scripts to run suites and generate reports
- `doc/` — documentation: test plan and requirement matrix (also available in the Notion)

## How execution works (important)
There is no real backend implementation in this portfolio.
Requests are executed against a **Postman Mock Server** using **saved Examples**.
The request header `x-mock-response-name` is used to select the correct response.  

## Prerequisites
- Node.js (for Newman)
- Postman (to create / host the Mock Server)

## Setup (Postman)
1. Import the **MASTER** collection from `postman/collections/master-all.postman_collection.json`
2. Import the environment from `postman/environments/qa-portfolio.postman_environment.json`
3. Create a Postman Mock Server **from the MASTER collection**
4. Set `base_url` in the environment to the Mock Server URL (e.g. `https://xxxx.mock.pstmn.io`)

## Run CLI
Smoke tests are grouped under folder `API_Smoke` inside the MASTER collection.
Same for Security and Regression tests, respectively in `API_Security` and `API_Regression`.

```bash
npm install
npm run smoke
npm run security
npm run regression