"""Search car dealers' ads with the ScrapeBadger Leboncoin Scraper API.

The same search endpoint in the Voitures category (`2`), limited to professional
sellers.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/search-cars.py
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
        "text": "peugeot 208",
        "category": "2",
        "owner_type": "pro",
        "limit": 10,
    },
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
