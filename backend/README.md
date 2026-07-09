# Diecast Vault — Pricing Proxy (Cloudflare Worker, placeholder)

**This is a design placeholder. It is not required to run the Diecast Vault app.**
The app defaults to `MockPricingProvider`, which produces offline demo estimates.
This folder exists so the future eBay Active Listings integration has a concrete,
testable contract to build against — and so it's obvious where marketplace
credentials would live if this ever became real.

## Why a backend proxy at all?

The Flutter client must never hold eBay API credentials, and the app must never
scrape eBay's HTML directly (unreliable, against eBay's terms, and easily broken
by a markup change). A thin server-side proxy is the standard, compliant way to
call a third-party API that requires a secret: the secret stays on the server,
and the client only talks to an endpoint you control.

## Endpoint contract

```
GET /price-search?query=...&year=...&series=...&condition=...&cardedLoose=...&barcode=...
```

Only `query` is required; the rest are optional filters the app can pass along to
narrow the search when available.

Response (always this shape, even in the current stub):

```json
{
  "query": "Chrome Track Beast HW Chrome Series",
  "source": "ebay_active_listings",
  "listingCount": 0,
  "low": 0,
  "average": 0,
  "median": 0,
  "high": 0,
  "currency": "USD",
  "confidence": "low",
  "listings": [
    { "title": "", "price": 0, "shipping": 0, "url": "", "imageUrl": "" }
  ]
}
```

`confidence` is `"low" | "medium" | "high"`, driven by sample size and how specific
the query was (a barcode match should score higher than a bare name search).

## What `src/index.ts` actually does right now

It validates the request, builds the query string the app sent, and returns a
**stubbed, all-zero response** in the exact shape above. Every place a real
integration needs to plug in is marked with a `TODO(ebay):` comment covering:

1. Exchanging `EBAY_CLIENT_ID` / `EBAY_CLIENT_SECRET` for an OAuth token via
   eBay's client-credentials flow.
2. Calling the eBay **Browse API** (`item_summary/search`) for **active listings
   only** — never sold/completed listings scraped from the web UI, and never
   anything outside eBay's official API.
3. Normalizing raw listings into `low` / `median` / `average` (trimmed, to
   reduce outlier sensitivity) / `high`, plus a `confidence` score.

## Setup, when you're ready to make this real

```bash
npm install -g wrangler
wrangler login

# Secrets — set these, never commit them:
wrangler secret put EBAY_CLIENT_ID
wrangler secret put EBAY_CLIENT_SECRET

wrangler deploy
```

Then in the Diecast Vault app's Settings screen, set **Backend Pricing Endpoint**
to your deployed Worker's URL and turn off **Mock Pricing Mode**. The app already
speaks this exact contract via `EbayActiveListingsPricingProvider` — no client
changes are needed once a real Worker is deployed.

## Non-goals

- No HTML scraping of eBay or any other marketplace.
- No storing eBay credentials anywhere except Cloudflare's secret store.
- No claim that "active listing price" equals "what this actually sells for" —
  that distinction is preserved end-to-end, from this API's naming down to the
  disclaimers shown in the app.
