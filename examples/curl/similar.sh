#!/usr/bin/env bash
# Get similar ads with the ScrapeBadger Leboncoin Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/similar.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/leboncoin/get-similar-ads

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/leboncoin/ads/3306286994/similar" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'limit=10'
