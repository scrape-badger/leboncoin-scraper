#!/usr/bin/env bash
# Search car dealers' ads with the ScrapeBadger Leboncoin Scraper API.
# The same search endpoint in the Voitures category (`2`), limited to professional
# sellers.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/search-cars.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/leboncoin/search-ads

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/leboncoin/search" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'text=peugeot 208' \
  --data-urlencode 'category=2' \
  --data-urlencode 'owner_type=pro' \
  --data-urlencode 'limit=10'
