#!/usr/bin/env bash
# NYC New Business Licenses - curl examples
# Replace YOUR_TOKEN with an Apify API token (https://console.apify.com/account/integrations).

set -euo pipefail

ACTOR="Turboextract~nyc-new-business-licenses"
TOKEN="${APIFY_TOKEN:-YOUR_TOKEN}"

# 1. New businesses with a phone in the latest 30 days (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "licensedWithinDays": 30,
    "withPhoneOnly": true,
    "maxResults": 500
  }'

# 2. New home improvement contractors in Brooklyn and Queens (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "licensedWithinDays": 60,
    "categories": [
      "home improvement"
    ],
    "boroughs": [
      "Brooklyn",
      "Queens"
    ],
    "maxResults": 200
  }'

# 3. New electronics and secondhand stores this quarter (wait and get the dataset items in one call)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/run-sync-get-dataset-items?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "licensedWithinDays": 90,
    "categories": [
      "electronics",
      "secondhand"
    ],
    "maxResults": 100
  }'
