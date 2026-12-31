---
title: "Services"
description: "Long-running Go infrastructure you deploy rather than invoke: a configurable reverse-proxy gateway with rate limiting, circuit breaking, and MCP routing, plus a cron-compatible job scheduler with OpenTelemetry built in."
date: 2026-12-31
---

## What this section is about

This part of the site covers the pieces that **run continuously**. Everything else in the portfolio's tooling is something you invoke — a CLI you call, an analyzer CI runs, a generator you point at a directory. These two are processes you deploy, keep alive, and watch:

- [**api-gateway**](api-gateway/) — sits in front of your services and decides which request goes where.
- [**astromech**](astromech/) — sits beside them and decides when scheduled work runs.

Both are sized for a small constellation of services rather than a fleet. That's a deliberate ceiling: the gap in this space isn't at the top end, where Envoy and Temporal are excellent, but at the point where a handful of services need routing and scheduling without the operational weight those bring.

Everything here lives on [GitHub](https://github.com/jedi-knights), all MIT-licensed.

## A quick vocabulary for newcomers

- **Reverse proxy** — a server that sits in front of other servers and decides which request goes where. Adds rate limiting, authentication, retries, and observability without changing the services behind it.
- **Gateway** — conceptually the same as a reverse proxy; the word usually implies more decision-making (auth, policy, aggregation) and less pure forwarding.
- **Rate limiting** — capping how many requests a caller may make in a window, so one noisy client can't starve the others.
- **Circuit breaking** — when a downstream service starts failing, stop calling it for a while instead of piling on. Prevents one sick service from cascading into an outage.
- **Middleware** — a layer that wraps every request to add a cross-cutting behavior: logging, authentication, compression. "Pluggable" means you can add your own without forking.
- **MCP** — Model Context Protocol, the standard that lets an AI assistant call external tools. Routing it means the gateway can sit in front of MCP servers the way it sits in front of HTTP APIs.
- **Job scheduler** — a long-running program that triggers other programs on a schedule. `cron` is the classic example.
- **Daemon** — a program that runs in the background indefinitely rather than finishing and exiting.
- **Overlap policy** — what a scheduler does when a job is still running and its next trigger arrives: skip it, queue it, or run both at once. Getting this wrong is how a slow job quietly turns into fifty concurrent copies of itself.
- **OpenTelemetry** — the vendor-neutral standard for traces, metrics, and logs. "Out of the box" means you get them without writing instrumentation.

## What's in this section

### Routing

- [**api-gateway**](api-gateway/) — configurable Go reverse-proxy gateway. Rate limiting, circuit breaking, MCP routing, and pluggable middleware, sized to sit in front of a small constellation of services without turning the ops story into a research project.

### Scheduling

- [**astromech**](astromech/) — Linux-cron-compatible job scheduler for Go, shipped as both a library and a daemon. Same crontab syntax, different runtime: OpenTelemetry out of the box, YAML configuration, and a per-job overlap policy. Cron, with real observability.

## How this relates to the rest

These are the generic pieces of infrastructure. The domain-specific service families built on top of this kind of foundation have their own sections: [Identity](/identity/) is a reference OAuth 2.0 and OIDC platform, and [Locus](/locus/) is the location-services monorepo. For the standalone CLI that audits whether a running HTTP service obeys the specification, see [wireaudit](/analysis/wireaudit/).

## Where this is going

The gateway's next frontier is policy — expressing "who may call what, under which conditions" as configuration rather than middleware code, with [Identity](/identity/) as the token authority behind it.

Everything lives under [github.com/jedi-knights](https://github.com/jedi-knights).
