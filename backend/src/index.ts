/**
 * Diecast Vault pricing proxy — Cloudflare Worker skeleton.
 *
 * This is a DESIGN PLACEHOLDER, not a working integration. It exists so the
 * app's backend contract is concrete and testable before any real eBay
 * credentials exist. It is NOT required to run the Diecast Vault MVP —
 * the app defaults to an offline mock pricing provider.
 *
 * Responsibilities this Worker is meant to own (and the Flutter app never
 * should):
 *   - Hold eBay API credentials (via Cloudflare secrets, never in source).
 *   - Call eBay's Browse API for ACTIVE listings only (no scraping, no
 *     unofficial endpoints).
 *   - Normalize eBay's response into the flat shape the app expects.
 *   - Compute median/trimmed-average pricing and a confidence score, since
 *     "active listing asking price" must never be presented as equivalent
 *     to actual sold/market value.
 */

export interface Env {
  // Set via `wrangler secret put EBAY_CLIENT_ID` — never committed.
  EBAY_CLIENT_ID?: string;
  // Set via `wrangler secret put EBAY_CLIENT_SECRET` — never committed.
  EBAY_CLIENT_SECRET?: string;
  // Non-secret config from wrangler.toml [vars].
  EBAY_ENV?: string;
}

interface NormalizedListing {
  title: string;
  price: number;
  shipping: number;
  url: string;
  imageUrl?: string;
}

interface NormalizedPriceSearchResponse {
  query: string;
  source: "ebay_active_listings";
  listingCount: number;
  low: number;
  average: number;
  median: number;
  high: number;
  currency: string;
  confidence: "low" | "medium" | "high";
  listings: NormalizedListing[];
}

export default {
  async fetch(request: Request, env: Env): Promise<Response> {
    const url = new URL(request.url);

    if (url.pathname !== "/price-search") {
      return new Response("Not found", { status: 404 });
    }

    const query = url.searchParams.get("query") ?? "";
    if (!query.trim()) {
      return jsonResponse({ error: "Missing required 'query' parameter." }, 400);
    }

    // Optional filters the app may send. A real implementation would fold
    // these into the eBay search query / post-filtering.
    const year = url.searchParams.get("year");
    const series = url.searchParams.get("series");
    const condition = url.searchParams.get("condition");
    const cardedLoose = url.searchParams.get("cardedLoose");
    const barcode = url.searchParams.get("barcode");

    // TODO(ebay): Exchange EBAY_CLIENT_ID/EBAY_CLIENT_SECRET for an OAuth
    // application access token via eBay's client-credentials flow:
    //   POST https://api.ebay.com/identity/v1/oauth2/token
    //   Authorization: Basic base64(client_id:client_secret)
    //   grant_type=client_credentials&scope=https://api.ebay.com/oauth/api_scope
    // Cache the token (it's valid ~2 hours) in a KV namespace or Durable
    // Object rather than fetching it on every request.

    // TODO(ebay): Call the Browse API for ACTIVE listings only:
    //   GET https://api.ebay.com/buy/browse/v1/item_summary/search
    //     ?q={query}&filter=buyingOptions:{FIXED_PRICE|AUCTION}
    //   Authorization: Bearer {access_token}
    // Combine `barcode` as a GTIN filter when present for a tighter match.

    // TODO(ebay): Once you have raw listings, normalize price + shipping
    // per item, then compute:
    //   - low / high from the raw range
    //   - median (sort prices, take the middle value)
    //   - average as a TRIMMED mean (drop top/bottom ~10%) to reduce the
    //     effect of outlier "buy it now or best offer" listings
    //   - confidence: low listingCount or a vague query => "low"; a decent
    //     sample with a specific query (year+series+barcode) => "high"

    // For now, return a clearly-fake stubbed response so the endpoint
    // contract can be exercised end-to-end without real credentials.
    const stub: NormalizedPriceSearchResponse = {
      query: [query, series, year, condition, cardedLoose, barcode]
        .filter(Boolean)
        .join(" "),
      source: "ebay_active_listings",
      listingCount: 0,
      low: 0,
      average: 0,
      median: 0,
      high: 0,
      currency: "USD",
      confidence: "low",
      listings: [],
    };

    return jsonResponse(stub, 200);
  },
};

function jsonResponse(body: unknown, status: number): Response {
  return new Response(JSON.stringify(body), {
    status,
    headers: { "content-type": "application/json" },
  });
}
