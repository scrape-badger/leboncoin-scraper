#!/usr/bin/env bash
# Find a location with the ScrapeBadger Leboncoin Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/locations.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/leboncoin/search-locations

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/leboncoin/locations/search" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'q=Lyon'
