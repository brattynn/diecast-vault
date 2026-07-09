# Diecast Vault

A local-first collection tracker for Hot Wheels **die-cast vehicles** — built as a
portfolio-quality proof-of-concept MVP in Flutter.

Diecast Vault lets a collector catalog their die-cast cars with rich metadata and
photos, scan a barcode to speed up entry, and see an **estimated** current value
for each item and the collection as a whole — clearly labeled as an estimate, never
an appraisal. It intentionally covers only die-cast vehicles, not the wider world
of Hot Wheels merchandise (playsets, apparel, etc.).

## About this project

This is a personal portfolio project, not a commercial product. It was built with
the assistance of AI coding tools (Claude), used as a development accelerator under
my direction — I defined the scope, architecture requirements, feature set, and
product/UX decisions documented throughout this README, and reviewed the resulting
implementation. I'm sharing it publicly to demonstrate how I approach structuring a
non-trivial Flutter app: layered architecture, local-first persistence, and a
pricing-integration design that stays honest about what's real data and what isn't.

## Why this exists

This project exists to demonstrate a specific set of engineering skills together
in one coherent app: clean layered architecture in Flutter, local-first persistence
with Drift/SQLite, camera-based barcode scanning, local image handling, and —
maybe most importantly — designing a **provider-based pricing abstraction** that
works fully offline today but is deliberately shaped to accept a real, credentialed
marketplace integration later without touching a single line of UI code.

## MVP scope

**In scope:**
- Full CRUD for die-cast vehicles with the metadata fields collectors actually
  track (casting, series, year, toy/collector numbers, base codes, wheel type,
  category, condition, carded/loose, purchase info, storage location, notes).
- Local photo capture/attachment, stored as files in the app's own documents
  directory.
- Barcode scanning that prefills known items and gracefully falls back to manual
  entry for anything it doesn't recognize.
- A dashboard with collection-wide stats (total value, gain/loss vs. purchase
  cost, carded/loose counts, recently added, highest value).
- A fully offline **demo pricing mode** so the app is reliably demoable without
  any network access or credentials.
- CSV export of the whole collection.

**Explicitly out of scope for the MVP:**
- User accounts, authentication, or any kind of login.
- Cloud sync or multi-device support.
- Direct calls to eBay (or any marketplace) from the Flutter client.
- CSV import (the button exists and is clearly labeled "coming soon").
- Sold-listing / historical market pricing (documented as a future feature).

## Tech stack

| Concern            | Choice                                             |
|---------------------|-----------------------------------------------------|
| Framework           | Flutter (Dart 3, Material 3)                        |
| State management    | Riverpod (`flutter_riverpod`)                       |
| Routing             | `go_router`, with a `StatefulShellRoute` bottom nav  |
| Local database      | Drift (SQLite) via `sqlite3_flutter_libs`           |
| Scalar app settings | `shared_preferences`                                |
| Barcode scanning    | `mobile_scanner`                                    |
| Photos              | `image_picker` + files in the app documents dir     |
| CSV export          | `csv` + `share_plus`                                |
| Future backend calls| `http` (against a proxy, never a marketplace directly)|

## Local-first design

There is no login, no account, and no server the app depends on to function.
Every vehicle, photo, and pricing history entry lives in a single SQLite
database file inside the app's own sandboxed documents directory. Uninstalling
the app removes all of it; there's nothing anywhere else. This is a deliberate
MVP boundary, not an oversight — see **Current limitations** below for what
that trades away.

### How local storage works

- **Schema**: three tables — `Vehicles`, `VehiclePhotos`, and
  `PricingHistoryEntries` — defined with Drift in
  [`lib/data/local/database/tables.dart`](lib/data/local/database/tables.dart).
  Enum fields (condition, item format, category, pricing source/confidence)
  are stored as their Dart enum name as plain text and parsed back in the
  repository layer, keeping the DB schema simple and human-readable if you
  ever open the `.sqlite` file directly.
- **Row types vs. domain models**: Drift's generated row classes are renamed
  via `@DataClassName` (e.g. `VehicleRow`, `VehiclePhotoRow`) so they never
  collide with the plain, framework-agnostic domain models in
  `lib/data/models/` (`DiecastVehicle`, `VehiclePhoto`, ...). Repositories are
  the only place that ever imports both — the rest of the app only sees plain
  models.
- **Pricing history, not a single "current price" row**: there's no separate
  "latest estimate" table. Every computed estimate is inserted as a new
  `PricingHistoryEntries` row, and "the current estimate" is simply the most
  recent row for that vehicle. This gives a history view for free.
- **Demo seeding is interruption-safe**: whether to seed sample data is decided
  by checking `SELECT COUNT(*) FROM vehicles` — a real existence check — rather
  than a separate "have I seeded before?" flag, and the whole insert runs in
  one transaction. A flag can drift out of sync with the data if the app is
  killed mid-seed; an existence check and a transaction can't.

### How barcode scanning works

Tapping **Scan Barcode** on the Add/Edit screen opens a full-screen camera view
(`mobile_scanner`). Once a code is captured, the app:
1. Checks the user's **own collection** for a vehicle with that barcode.
2. Falls back to a small, clearly-fictional **demo catalog**
   (`lib/data/local/seed/demo_seed_data.dart`) for a "not owned yet, but
   recognized" match.
3. If neither matches, keeps the scanned code and lets the user fill in the
   rest by hand.

Barcode scanning **cannot** reliably distinguish every casting or color
variant — Hot Wheels doesn't put that level of detail on a UPC — so the app
says so explicitly in the scanner UI and treats every match as a starting
point to confirm, not a guaranteed identification.

### How photo storage works

Photos are picked via `image_picker` (camera or gallery), then immediately
copied into `{app documents}/images/{vehicleId}/{uuid}.jpg` by
`ImageStorageService`. Only that resulting file path is ever saved to the
database — the app never depends on the original picked file still existing
somewhere else. The first photo (by sort order) is used as the thumbnail
everywhere the vehicle appears in a list. Deleting a vehicle also deletes its
photo files, not just the database rows.

## Why direct eBay scraping is avoided

Three reasons, in order of importance:
1. **It violates eBay's terms of service.** Scraping HTML instead of using the
   official API is exactly the kind of thing a marketplace's ToS forbids.
2. **It's fragile.** A scraper breaks the moment eBay changes a class name or
   page layout — with no warning until pricing silently goes wrong.
3. **It can't be done safely from a mobile client anyway.** Any real
   integration needs credentials, and credentials in a distributed mobile app
   are not secret — anyone can decompile the APK/IPA and extract them.

So the design routes all future real pricing through a small backend proxy
(see `/backend`) that holds credentials server-side and calls eBay's official,
compliant **Browse API** for active listings only.

## How the pricing-provider architecture works

```
PricingProvider (abstract)
├── MockPricingProvider              — offline demo estimates (default)
├── ManualPricingProvider            — the user's own entered valuation
└── EbayActiveListingsPricingProvider — calls a backend proxy (placeholder)

PricingRepository
  - picks a provider per vehicle (manual valuation always wins; otherwise
    Mock Pricing Mode setting decides Mock vs. eBay)
  - persists results as PricingHistoryEntries rows
  - derives CollectionStats for the dashboard
```

- **`PriceEstimate`** (`lib/data/models/price_estimate.dart`) is the value
  object every provider returns: low/average/median/high, currency, source,
  confidence, sample size, active listing count, and a timestamp.
- **`MockPricingProvider`** derives a plausible-looking (but entirely made up)
  band from the vehicle's category, then applies a condition × carded/loose
  multiplier table (`lib/core/utils/pricing_multipliers.dart`) — carded near
  mint scores highest, carded damaged is moderate, loose mint is lower than
  carded near mint, loose played is lowest. A small deterministic jitter
  (seeded from the vehicle's id) keeps "Refresh" from returning a bit-for-bit
  identical number every time, without pretending to be a live feed.
- **`ManualPricingProvider`** just echoes the user's own number back as a
  `PriceEstimate` with `confidence: high` — the user's own valuation always
  takes priority when set.
- **`EbayActiveListingsPricingProvider`** never talks to eBay. It calls a
  user-configured backend URL (Settings → Backend Pricing Endpoint) and parses
  the normalized JSON contract documented in `/backend`. If no backend is
  configured, or the request fails, it throws a typed exception that the UI
  surfaces as "pricing unavailable" rather than crashing or silently
  substituting a different provider.
- **Estimated total value** is always `selected estimate × quantity owned`,
  computed at read time — never stored, so it's always consistent with the
  latest quantity.
- Every price shown in the UI sits next to a disclaimer
  (`DisclaimerBanner` widget) — this is treated as a hard requirement, not a
  cosmetic detail, since the whole point of the architecture is to never
  conflate "estimate" with "appraisal" or "market value."

## How a future Cloudflare Worker + eBay Browse API integration would work

See [`/backend`](backend/README.md) for the full design. In short: a
Cloudflare Worker exposes `GET /price-search`, holds `EBAY_CLIENT_ID` /
`EBAY_CLIENT_SECRET` as Cloudflare secrets (never in source), exchanges them
for an OAuth token via eBay's client-credentials flow, calls the Browse API
for **active listings only**, and returns a normalized JSON shape (low/median/
average/high/confidence/sample listings). `backend/src/index.ts` is a working
skeleton of that contract today — it validates requests and returns a stubbed,
all-zero response, with every eBay-specific step marked `TODO(ebay):` for
exactly where real credentials and API calls would go. Once deployed, the
Flutter app needs **zero code changes** — `EbayActiveListingsPricingProvider`
already speaks this exact contract.

## Current limitations

- Pricing is demo/mock data by default; nothing in this build reflects real
  market prices.
- No accounts, no cloud sync, no cross-device backup — losing the device or
  reinstalling the app loses the data (this is by design for the MVP, not a
  bug).
- CSV import is a labeled placeholder, not implemented.
- The eBay-backed pricing provider requires a backend this repo doesn't
  deploy for you (see `/backend`) — without one configured, that mode simply
  reports "pricing unavailable."
- Currency conversion isn't implemented — mock estimates are always computed
  in USD; changing the display currency changes formatting only.
- Barcode matching is a best-effort convenience, not an authoritative Hot
  Wheels database lookup.

## Future roadmap

- Real eBay Browse API integration behind the existing backend contract.
- Sold-listing history (distinct from active-listing asking price) once a
  compliant data source is identified.
- CSV import to round-trip the export format.
- Insurance report / collection value PDF export.
- Photo-backed inventory report.
- Optional encrypted local backup/restore file (still no cloud dependency).

## How to run the app

```bash
flutter pub get
flutter run
```

No environment variables, API keys, or backend deployment are required — the
app seeds a small, clearly-labeled set of fictional sample vehicles on first
launch and runs entirely offline in Mock Pricing Mode.

To regenerate Drift's generated code after changing a table or DAO:

```bash
dart run build_runner build --delete-conflicting-outputs
```

To run the test suite:

```bash
flutter test
```

## Portfolio notes

A few engineering decisions worth calling out explicitly:

- **Local-first architecture.** Nothing about this app requires a server to
  be useful. That's a real design choice: a collector should be able to trust
  their catalog to work on a plane, in a basement with no signal, or ten years
  from now regardless of whether some backend is still running.
- **Provider-based pricing abstraction.** `PricingProvider` is a small
  interface specifically so the offline demo mode, a user's manual valuation,
  and a future real marketplace integration are interchangeable from the
  UI's point of view. The UI only ever asks `PricingRepository` for "the
  current estimate" — it has no idea, and doesn't need to know, which
  provider answered.
- **Clean separation between the app and marketplace integrations.** The
  Flutter client cannot leak marketplace credentials because it never has
  any — `EbayActiveListingsPricingProvider` only ever calls a URL the user
  configures, and that URL is expected to be a proxy the developer controls,
  not eBay itself.
- **Responsible handling of third-party marketplace data.** The design
  repeatedly draws a line between "active listing asking price" and "actual
  market value" — in the data model (`activeListingCount`, `confidence`), in
  the backend contract's naming, and in the UI copy. This isn't incidental;
  conflating the two is a common and misleading mistake in collector-value
  tools.
- **Offline demo mode for reliable presentation.** A portfolio demo that
  depends on network access, a live third-party API, and someone else's
  uptime is a demo that can fail at the worst possible moment. Mock Pricing
  Mode being the default means this app can always be demoed cold.
