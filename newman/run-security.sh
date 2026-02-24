#!/usr/bin/env bash
set -euo pipefail

COLL="postman/collections/master-all.postman_collection.json"
ENV="postman/environments/QA Portfolio - Env.postman_environment.json"
OUT="newman/reports"

mkdir -p "$OUT"

npx newman run "$COLL" \
  --environment "$ENV" \
  --folder "API_Security" \
  --reporters cli,htmlextra,junit \
  --reporter-htmlextra-export "$OUT/security-report.html" \
  --reporter-junit-export "$OUT/security-junit.xml"