// Get a seller's ads with the ScrapeBadger Leboncoin Scraper API.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/seller-listings.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/endpoint/leboncoin/get-seller-listings

const userId = 'e8423e2d-e671-4d7c-86f3-d573aa02bb91';
const params = new URLSearchParams({
  limit: '10',
});

const response = await fetch(`https://scrapebadger.com/v1/leboncoin/sellers/${encodeURIComponent(userId)}/listings?${params}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
