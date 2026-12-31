---
title: "Locus"
description: "A monorepo of small location-services microservices — places near a ZIP, address ↔ coordinate geocoding, offline time zones — built on open data (OpenStreetMap, Nominatim, Census ZCTA, timezone-boundary-builder)."
date: 2026-12-30
---

## What this section is about

**jk-locus** is a monorepo of small Go microservices that answer the questions every location-aware app ends up needing: where is this address, what parks are near this ZIP, what time zone is this point in. One repo, one Go module, one Fly app per capability. Open-data upstreams — OpenStreetMap, Nominatim, Census ZCTA, timezone-boundary-builder — with the attribution each one requires surfaced in every response.

The repo exists because the Jedi-Knights portfolio needed a stable home for location capabilities that could serve multiple apps without any one of them owning the code. Kickabout's "find a park near this ZIP" picker was the first consumer; a future youth-sports or carpool app would plug into the same surface.

## A quick vocabulary for newcomers

- **POI (Point of Interest)** — a named feature on a map: a park, a field, a cafe. Every mapping platform has a catalog; the one here is extracted from OpenStreetMap via the Overpass API.
- **Geocoding** — resolving a street address string to a `(lat, lon)` pair. **Reverse geocoding** goes the other way: a coordinate to the nearest address.
- **ZCTA (ZIP Code Tabulation Area)** — the Census Bureau's polygon for a US ZIP code. Each ZCTA has a centroid that is close-enough for "parks within N km of this ZIP" queries without a geocoding round trip.
- **Overpass API** — a read-only query interface over the OpenStreetMap database. You send Overpass QL, you get GeoJSON back. Fair-use capped at ~10 000 queries/day on the public endpoint.
- **Nominatim** — the OpenStreetMap-run geocoder. Public usage policy: one request per second, required `User-Agent` with a real contact email.
- **ODbL (Open Database License)** — the license OpenStreetMap data ships under. Redistributing derived results requires attribution ("© OpenStreetMap contributors"); any UI that renders the data must surface the credit.
- **IANA time zone** — the canonical identifier for a time zone (`America/New_York`, not `EST`). Feed it to Go's `time.LoadLocation`, Python's `zoneinfo.ZoneInfo`, or any standard tz-aware library.

## The services

Six microservices, each its own Fly app under the `jk-locus-*` prefix.

### Live today

- [**places**](places/) — POI search. `GET /places/parks?zip=&sport=&radius_km=&limit=` returns nearby OSM pitches by category, keyed by ZIP. Overpass upstream; ZIP → centroid comes from the embedded Census ZCTA Gazetteer (zero network for that step). Kickabout's event-location picker is the first consumer.
- [**geocoder**](geocoder/) — address ↔ coordinate. `GET /geocoder/forward?q=`, `GET /geocoder/reverse?lat=&lon=`, plus a pure-offline `GET /geocoder/zip/{zip}` that answers from the same Gazetteer. Nominatim upstream, OSMF 1 req/s cap enforced on outgoing calls.
- [**tz**](tz/) — offline IANA zone lookup. `GET /tz?lat=&lon=` returns `{tz, utc_offset_seconds}`. Pure in-process — no network — via [timezone-boundary-builder](https://github.com/evansiroky/timezone-boundary-builder) polygons behind an R-tree spatial index. Sub-millisecond typical latency.

### Reserved for v2 {#roadmap}

Three services ship as scaffolded 501 stubs today. The Fly app names exist and the api-gateway routes are reserved so consumers can start coding against the surface; the real engines land once a self-hosted Valhalla tile pipeline is in place.

- **routing** — `A → B → path + duration`. Planned engine: self-hosted Valhalla.
- **matrix** — `M origins × N destinations → travel-time matrix`. Planned engine: Valhalla `sources_to_targets`.
- **isochrone** — `origin + time budget → reachable polygon`. Planned engine: Valhalla `isochrone`.

Call any of these today and you get `501 Not Implemented` with a JSON body that names the planned engine and this page. The free-text-fallback pattern used by Kickabout's event picker is the right shape for callers that can't block on v2 — pick the structured coord when the service is live, fall through to free-text otherwise.

## How it fits together

```
  consumer app ──▶ api-gateway (jedi-knights.tech/<svc>/*)
                            │
          ┌─────────────────┼───────────────────┐
          ▼                 ▼                   ▼
     jk-locus-places   jk-locus-geocoder   jk-locus-tz   …
          │                 │                   │
          ▼                 ▼                   ▼
     Overpass API      Nominatim           (offline)
     (ODbL)            (ODbL)              timezone-boundary-builder
                                           (CC-BY-SA)
```

Every service runs on Fly.io behind the shared [api-gateway](/services/api-gateway/). The browser never calls a `jk-locus-*` Fly app directly — consumer apps proxy through their own Go API, which keeps attribution rendering centralized and sidesteps CORS entirely. Every response carries an `attribution` string; any rendered UI must surface it.

## Attribution

- **OpenStreetMap** data — Overpass results and Nominatim results both come from OSM — under the [Open Database License](https://www.openstreetmap.org/copyright). Rendered as `© OpenStreetMap contributors` on every consuming page.
- **Census ZCTA Gazetteer** — public domain, U.S. Census Bureau 2024 vintage. Used for the offline ZIP → centroid lookup.
- **timezone-boundary-builder** polygons — [CC-BY-SA](https://creativecommons.org/licenses/by-sa/4.0/), redistributed via the `tzf` / `tzf-rel-lite` Go modules.

Everything lives under [github.com/jedi-knights/jk-locus](https://github.com/jedi-knights/jk-locus).
