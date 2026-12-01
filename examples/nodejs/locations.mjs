// Find a location with the ScrapeBadger Leboncoin Scraper API.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/locations.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/endpoint/leboncoin/search-locations

const params = new URLSearchParams({
  q: 'Lyon',
});

const response = await fetch(`https://scrapebadger.com/v1/leboncoin/locations/search?${params}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
