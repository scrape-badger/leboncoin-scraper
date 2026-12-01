"""Get a seller's ads with the ScrapeBadger Leboncoin Scraper API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/seller-listings.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/leboncoin/get-seller-listings
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

user_id = "e8423e2d-e671-4d7c-86f3-d573aa02bb91"

response = requests.get(
    f"https://scrapebadger.com/v1/leboncoin/sellers/{user_id}/listings",
    headers={"X-API-Key": API_KEY},
    params={
        "limit": 10,
    },
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
