"""Get ad details with the ScrapeBadger Leboncoin Scraper API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/ad.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/leboncoin/get-ad
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

list_id = "3306286994"

response = requests.get(
    f"https://scrapebadger.com/v1/leboncoin/ads/{list_id}",
    headers={"X-API-Key": API_KEY},
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
