#!/usr/bin/env bash
# List departments with the ScrapeBadger Leboncoin Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/departments.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/leboncoin/list-departments

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/leboncoin/departments" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
