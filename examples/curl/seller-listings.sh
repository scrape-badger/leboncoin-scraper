#!/usr/bin/env bash
# Get a seller's ads with the ScrapeBadger Leboncoin Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/seller-listings.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/leboncoin/get-seller-listings

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/leboncoin/sellers/e8423e2d-e671-4d7c-86f3-d573aa02bb91/listings" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'limit=10'
