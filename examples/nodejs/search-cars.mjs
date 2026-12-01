// Search car dealers' ads with the ScrapeBadger Leboncoin Scraper API.
//
// The same search endpoint in the Voitures category (`2`), limited to professional
// sellers.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/search-cars.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/endpoint/leboncoin/search-ads

const params = new URLSearchParams({
  text: 'peugeot 208',
  category: '2',
  owner_type: 'pro',
  limit: '10',
});

const response = await fetch(`https://scrapebadger.com/v1/leboncoin/search?${params}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
