#!/usr/bin/env bash
set -euo pipefail

COLL="postman/collections/master-all.postman_collection.json"
ENV="postman/environments/QA Portfolio - Env.postman_environment.json"
OUT="newman/reports"

mkdir -p "$OUT"

npx newman run "$COLL" \
  --environment "$ENV" \
  --folder "API_Regression" \
  --reporters cli,htmlextra,junit \
  --reporter-htmlextra-export "$OUT/regression-report.html" \
  --reporter-junit-export "$OUT/regression-junit.xml"