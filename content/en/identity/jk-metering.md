---
title: "jk-metering — the metering plane for the portfolio"
description: "The billing shim that converts audit events into Lago usage events. One repo, two binaries: the worker that drains the audit pipeline, and the ingest HTTP entry point for web clients."
date: 2026-12-25
tags: ["metering", "billing", "go", "lago", "hexagonal"]
---

## What it is

**jk-metering** is the metering plane for the Jedi-Knights portfolio. It turns the audit events the identity platform emits into Lago usage events — one billable event per real action — so the billing pipeline has the same durability as the audit record.

One repo, two binaries:

- **`jk-metering`** (the **worker**) polls the `audit_events` table written by [`go-platform/audit/durable`](https://github.com/jedi-knights/go-platform/tree/main/audit/durable), transforms each row into a Lago event, and posts it to [Lago's Event API](https://docs.getlago.com/api-reference/events/create-an-event).
- **`jk-metering-ingest`** (the **ingest**) is an HTTP entry point so web apps and single-page apps can emit billable events through `POST /metering/events` without importing the audit library. It validates RS256 bearer tokens against the identity-platform-go JWKS, derives `actor_type` / `actor_id` / `subject_id` from the token, and emits through the same durable sink the worker drains.

## Who it's for

The identity platform's hosting layer. If you're running the platform in production and billing customers for usage, this is the piece that turns "something happened" into "something to bill for."

## What it exists to solve

[identity-platform-go ADR-0019](https://github.com/jedi-knights/identity-platform-go/blob/main/docs/adr/0019-usage-accounting-and-billing.md) establishes the audit pipeline as the single event stream for both **compliance audit** and **usage billing**. The `durable` sink in `go-platform/audit/durable` persists every emission so the bill cannot have gaps; this service is the consumer that transforms those rows into Lago events.

**End-to-end exactly-once** is delivered by two dedupes:

- The worker marks `consumed_at` on success, so the row is never re-fetched.
- Lago dedupes by `transaction_id`, so a retry after a transient network error never produces a double-bill.

## What's shipped today

### The worker (`jk-metering`)

- Postgres `EventSource` backed by `audit_events` — configurable table name, polling interval, batch size.
- Pure `transformer` — every audit event becomes one Lago event with `code = "usage"` and every envelope field flattened into Lago `properties`. No I/O in the transform.
- All SKU discrimination happens via Lago billable-metric filters on `event_type`, `resource_kind`, `resource_parent`, `resource_path`, `actor_type`, etc. **Adding a new SKU requires zero code changes in jk-metering — only Lago admin configuration.**
- Billing identity is configurable (`METERING_METERING_BILLING_IDENTITY=subject|actor|client`) so one platform instance can bill users, machine actors, or client applications depending on the product.
- Rate and lag heartbeats on a configurable cadence; the heartbeat escalates to `ERROR` when the oldest-unconsumed age crosses a threshold, so Fly log alerts fire on a stuck pipeline without extra monitoring.

### The ingest (`jk-metering-ingest`)

- `POST /metering/events` — the single endpoint web apps / SPAs call to record a billable event.
- RS256 bearer-token middleware validating against the identity-platform-go JWKS; the JWKS fetcher is cached with a short TTL so a key rotation on the auth-server propagates automatically.
- `actor_type` / `actor_id` / `subject_id` all derived from the verified token — the client cannot lie about who it is.
- Emits through the same `audit/durable` sink the worker drains, so the ingest path inherits the same exactly-once guarantees.

### Deployment

- Separate Fly.io apps for the worker and the ingest — `fly.toml` for the worker, `fly.ingest.toml` for ingest.
- Each app runs as its own replica count; the worker is typically one or two instances, ingest is a web-service scale.

## The architecture

Strict hexagonal, mirroring the rest of the portfolio.

```
cmd/
├── worker/main.go     composition root for the worker
└── ingest/main.go     composition root for ingest
internal/
├── config/            viper env config (METERING_*)
├── domain/            AuditEvent + LagoEvent value types
├── ports/             EventSource + MeterSink interfaces
├── application/       (worker only) transformer + poll loop
├── ingest/            (ingest only) handler + auth + JWKS
└── adapters/outbound/
    ├── postgres/      EventSource on audit_events
    └── lago/          MeterSink on Lago Event API
```

The transformer is a pure property pump: every audit event becomes one Lago event with every envelope field flattened. SKU discrimination lives entirely in Lago.

## Status

**In production** for the first platform-tier customers. The worker and ingest paths are deployed to Fly.io as separate apps and drain continuously.

## What you'll need

- **Go 1.26+**
- **PostgreSQL** for the `audit_events` table (shared with the identity platform)
- **A Lago instance** (self-hosted or SaaS) and an API key

## Where to get it

[github.com/jedi-knights/jk-metering](https://github.com/jedi-knights/jk-metering)
