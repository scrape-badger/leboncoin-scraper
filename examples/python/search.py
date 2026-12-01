"""Search Leboncoin ads with the ScrapeBadger Leboncoin Scraper API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/search.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/leboncoin/search-ads
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

response = requests.get(
    "https://scrapebadger.com/v1/leboncoin/search",
    headers={"X-API-Key": API_KEY},
    params={
        "text": "vélo électrique",
        "department_id": "69",
        "price_min": 300,
        "limit": 10,
    },
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
