---
title: "places"
description: "ZIP + sport → nearby OpenStreetMap pitches. Overpass upstream, embedded Census ZCTA for the offline ZIP → centroid step, ODbL attribution on every response."
date: 2026-12-30
tags: ["locus", "places", "openstreetmap", "overpass", "go"]
---

## What it is

**jk-locus-places** answers one question: *given a US ZIP code and a sport, what nearby parks have a pitch for it?* The canonical caller is Kickabout's "Find a park nearby" picker — hosts type a ZIP, tap a result, and the structured coordinates attach to the event without ever typing an address.

```
GET /places/parks?zip=08053&sport=soccer&radius_km=10&limit=20
```

Response is a normalized list — the Overpass shape never leaks:

```json
{
  "results": [
    {
      "id": "osm:way/502911356",
      "name": "Memorial Field",
      "lat": 39.8724303,
      "lon": -74.8977931,
      "source": "openstreetmap",
      "source_url": "https://www.openstreetmap.org/way/502911356",
      "has_pitch": true,
      "sport_tags": ["soccer"],
      "confidence": 0.9
    }
  ],
  "attribution": "© OpenStreetMap contributors (ODbL)"
}
```

## How it works

Two stages, one upstream:

1. **ZIP → centroid.** Entirely offline. The Census Bureau's 2024 ZCTA Gazetteer (~34 000 rows) is embedded in the binary via `go:embed` and parsed once at startup; lookups are a map read. No network, sub-millisecond latency, public-domain data.
2. **Centroid + radius → pitches.** One query to the OpenStreetMap [Overpass API](https://wiki.openstreetmap.org/wiki/Overpass_API) matching `leisure=pitch` across nodes, ways, and relations, with the `sport` tag regex-matched to the requested sport. Overpass's `[out:json]` plus `out center tags;` returns geometry centroids and tag metadata in a single round trip — no second fetch to resolve coordinates.

Results are normalized before returning: nodes, ways, and relations collapse to one `Park` shape; deduplicated by source id; nearest-first sort against the ZCTA centroid; confidence scored (0.9 for a named feature with a single sport tag, 0.7 for unnamed, 0.6 for an ambiguous semicolon-list `sport=soccer;football` tag).

## Guardrails

- **Fair-use compliance.** Public Overpass is capped at ~10 000 queries/day. The service sends a required `User-Agent` with a real contact email (`locus@jedi-knights.tech`) and uses `[timeout:25]` server-side so the upstream can bail before the HTTP timeout. Response body wrapped in `MaxBytesReader(5 MiB)`.
- **Bounded inputs at every edge.** `zip` must be five digits, `sport` is `[a-z-]{2,20}`, `radius_km` clamped to 1-50, `limit` to 1-100. An invalid request produces a 400 before Overpass is touched; a public read endpoint without bounds would let one caller burn the daily quota in one burst.
- **Normalized schema.** Clients code against the `Park` shape in the OpenAPI spec, not Overpass's raw XML-shaped JSON. If Overpass's tag schema drifts (OSM contributors occasionally rename keys), only the mapper changes — the contract survives.
- **Attribution on empty results.** The ODbL obligation attaches to any rendered page, not just non-empty ones. Every response — including `results: []` — carries the credit string.

## Deploy shape

Single Fly app `jk-locus-places`, `shared-cpu-1x:256MB`, `min_machines_running = 1` (cache warmup matters). Behind the shared [api-gateway](/services/api-gateway/) at `/places/*` on the apex. The runtime image is distroless; the binary is ~15 MiB with the ZCTA data embedded.

## Where to look

- Repo: [github.com/jedi-knights/jk-locus](https://github.com/jedi-knights/jk-locus)
- Code: `cmd/places/`, `internal/places/`, `internal/zcta/`
- Contract: [`api/openapi/places.yaml`](https://github.com/jedi-knights/jk-locus/blob/main/api/openapi/places.yaml)
- Typed Go client: `github.com/jedi-knights/jk-locus/clients/go/locus/places`
