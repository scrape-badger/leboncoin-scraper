#!/usr/bin/env bash
# Get ad details with the ScrapeBadger Leboncoin Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/ad.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/leboncoin/get-ad

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/leboncoin/ads/3306286994" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
