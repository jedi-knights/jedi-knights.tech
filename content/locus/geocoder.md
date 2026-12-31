---
title: "geocoder"
description: "Address ↔ coordinate via Nominatim, plus a pure-offline US ZIP → centroid path from the embedded Census ZCTA Gazetteer. OSMF 1 req/s rate limit enforced on outgoing calls."
date: 2026-12-30
tags: ["locus", "geocoder", "nominatim", "openstreetmap", "go"]
---

## What it is

**jk-locus-geocoder** turns address strings into coordinates and vice versa. Three endpoints, two upstream profiles:

```
GET /geocoder/forward?q=<address>&limit=5    # Nominatim forward geocoding
GET /geocoder/reverse?lat=<n>&lon=<n>        # Nominatim reverse geocoding
GET /geocoder/zip/{zip}                       # offline — Census ZCTA Gazetteer
```

The ZIP path is the one Kickabout's event picker calls on every search: sub-10 ms response, zero network dependency, and the same Gazetteer-embedded data the sibling [places](../places/) service uses. The Nominatim-fronting paths exist for every future consumer that needs full-address lookup.

## How it works

### Forward + reverse (Nominatim)

The service holds one HTTP client with a `golang.org/x/time/rate` limiter configured at `rate.Every(time.Second)` with a burst of 1 — the floor the [OSMF Nominatim usage policy](https://operations.osmfoundation.org/policies/nominatim/) requires. `limiter.Wait(ctx)` runs before every outgoing call, so concurrent callers serialize to 1 req/s without the handler having to implement its own backoff. A missing `User-Agent` is a construction-time error, not a runtime one — a misconfigured deploy fails on boot, not after the first real request.

Responses are normalized into a stable `Place` + `Address` shape. Nominatim uses `town` or `village` when `city` is empty; the normalizer collapses those into `Address.City` so consumers don't need the fallback logic. Reverse geocoding's "unable to geocode" response (an open-ocean point, for instance) surfaces as `(nil, nil)` — not an error — so handlers can map "no match" to `404` without inspecting error strings.

### ZIP (offline)

The Census ZCTA Gazetteer (2024 vintage, public domain, ~34 000 rows) is embedded via `go:embed` and parsed once at startup. A ZIP lookup is a map read. The endpoint is intentionally narrow — it returns `{zip, lat, lon}` only; ZCTA centroids carry no authoritative state, city, or address. A client that needs those follows up with `/geocoder/reverse` on the returned coordinates.

## Guardrails

- **Outgoing rate limit enforced in-process.** The OSMF 1 req/s cap is a contract; a service that violates it gets blocked. Enforcement lives in the Nominatim client, not in the gateway or caller, so it holds even if the gateway's own rate limiting is misconfigured.
- **Bounded inputs.** `q` length 2-200, `lat` in ±90, `lon` in ±180, `limit` 1-20, `zip` five digits. Invalid input never reaches Nominatim.
- **Attribution matches the source.** `/forward` and `/reverse` return the Nominatim ODbL string; `/zip/{zip}` returns the Census ZCTA credit. Every response carries one of the two; a client rendering results anywhere must surface the matching string.

## Deploy shape

Single Fly app `jk-locus-geocoder`, `shared-cpu-1x:256MB`, `min_machines_running = 1`. Behind the shared [api-gateway](/services/api-gateway/) at `/geocoder/*` on the apex. The `NOMINATIM_USER_AGENT` env var carries the required contact email; `NOMINATIM_ENDPOINT` can be overridden to point at a self-hosted mirror when volume outgrows public fair-use.

## Where to look

- Repo: [github.com/jedi-knights/jk-locus](https://github.com/jedi-knights/jk-locus)
- Code: `cmd/geocoder/`, `internal/geocoder/`, `internal/zcta/`
- Contract: [`api/openapi/geocoder.yaml`](https://github.com/jedi-knights/jk-locus/blob/main/api/openapi/geocoder.yaml)
- Typed Go client: `github.com/jedi-knights/jk-locus/clients/go/locus/geocoder`
