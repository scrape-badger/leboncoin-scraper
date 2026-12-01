#!/usr/bin/env bash
# Search Leboncoin ads with the ScrapeBadger Leboncoin Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/search.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/leboncoin/search-ads

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/leboncoin/search" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'text=vélo électrique' \
  --data-urlencode 'department_id=69' \
  --data-urlencode 'price_min=300' \
  --data-urlencode 'limit=10'
