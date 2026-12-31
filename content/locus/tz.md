---
title: "tz"
description: "Offline IANA time-zone lookup for a point, with DST-aware UTC offset. Pure in-process via timezone-boundary-builder polygons behind an R-tree. Sub-millisecond latency."
date: 2026-12-30
tags: ["locus", "tz", "timezone", "go"]
---

## What it is

**jk-locus-tz** answers one question: *what IANA time zone contains this `(lat, lon)`, and what is its current UTC offset?* Sub-millisecond typical latency, no network, no CORS, no rate limits.

```
GET /tz?lat=40.7128&lon=-74.006
```

```json
{
  "tz": "America/New_York",
  "utc_offset_seconds": -18000,
  "source": "timezone-boundary-builder",
  "attribution": "Time zone boundaries: © timezone-boundary-builder contributors (CC-BY-SA)"
}
```

`tz` is the IANA zone name; feed it to Go's `time.LoadLocation`, Python's `zoneinfo.ZoneInfo`, or any other standard tz-aware library. `utc_offset_seconds` reflects any active DST adjustment at request time — a January query over NYC returns `-18000` (EST), a July query over the same point returns `-14400` (EDT).

## How it works

The service wraps [`github.com/ringsaturn/tzf`](https://github.com/ringsaturn/tzf) and its `tzf-rel-lite` data module. Both ship as pure Go. `tzf-rel-lite` packages the [timezone-boundary-builder](https://github.com/evansiroky/timezone-boundary-builder) GeoJSON as pre-indexed protobuf; `tzf.NewDefaultFinder()` loads it once at startup, after which lookups go through an R-tree spatial index with a ray-casting point-in-polygon test. Once the process is warm, a query is ~100 µs.

Offset computation is a `time.LoadLocation(name).In(time.Now()).Zone()` call. The Go runtime image is `distroless/static`, which has no OS tzdata; the binary therefore imports `_ "time/tzdata"` to embed Go's bundled copy. Adds a few MiB to the binary; cheaper than bumping to `distroless/base`.

## Guardrails

- **`(lat, lon)` order swap at the exact boundary.** `tzf`'s native API takes `(lng, lat)` — geographic-x-then-y. Every public jk-locus API takes `(lat, lon)`. The swap happens once, inside the service's `Finder` adapter, and a dedicated regression test asserts `Name(40.7128, -74.006) == "America/New_York"` against the real embedded dataset. If anyone "fixes" the swap, that test fails loudly.
- **Deterministic DST tests.** The service exposes a `WithNow` seam for tests to inject a fixed clock. Separate tests pin to January 15 (asserts `-18000` = EST active) and July 15 (asserts `-14400` = EDT active). The DST switch is the one behavior most likely to drift under refactor.
- **Bounded inputs.** `lat` in ±90, `lon` in ±180 at the handler edge. Invalid coordinates return 400 before `tzf` is touched.

## Deploy shape

Single Fly app `jk-locus-tz`, `shared-cpu-1x:256MB`, scales to zero (no upstream dependency, no cache warmup, sub-second cold start). Behind the shared [api-gateway](/services/api-gateway/) at `/tz/*` on the apex.

## Where to look

- Repo: [github.com/jedi-knights/jk-locus](https://github.com/jedi-knights/jk-locus)
- Code: `cmd/tz/`, `internal/tz/`
- Contract: [`api/openapi/tz.yaml`](https://github.com/jedi-knights/jk-locus/blob/main/api/openapi/tz.yaml)
- Typed Go client: `github.com/jedi-knights/jk-locus/clients/go/locus/tz`
