---
title: "wireaudit — probe a live HTTP/HTTPS API for protocol conformance"
description: "A standalone CLI that probes a running API and reports RFC 9110 / 9111 / 9112 conformance findings. The quiet class of problems unit tests never catch because they only show up on the wire."
date: 2026-12-25
tags: ["http", "conformance", "cli", "testing", "rfc"]
weight: 100
aliases:
  - /en/projects/wireaudit/
---

## What it is

**wireaudit** is a standalone CLI that probes a live HTTP / HTTPS API and reports **RFC 9110 / 9111 / 9112** protocol-conformance findings.

RFC 9110 is the current HTTP semantics spec. 9111 is caching. 9112 is HTTP/1.1 syntax. Modern APIs get most of this right, but the subtle failures accumulate: a status code with the wrong body shape, cacheability headers that disagree with the method, framing edge cases, conditional-request handling that quietly lies to the client. Unit tests don't catch these because the server never answers them to itself.

## Who it's for

API authors who want to stop shipping subtle protocol bugs. Also: anyone evaluating a third-party API before integrating.

## What's shipped today

- **Status-code audits** — body shape vs. code (`204 No Content` must not have a body; `304 Not Modified` must not have `Content-Type`), range errors, and reserved-code use.
- **Caching audits** — `Cache-Control` directives that conflict, `Vary` + `Age` + `ETag` interaction, revalidation path on `If-None-Match`.
- **Framing audits** — `Content-Length` vs. `Transfer-Encoding: chunked`, trailer-header handling, early-hints behavior.
- **Method semantics** — idempotency expectations for `PUT` / `DELETE` / `GET` (observed over repeated calls), `OPTIONS` response shape, safe-method side-effect detection.
- **Report shapes** — console summary, JSON for pipelines, JUnit XML for CI.
- **Config** — endpoint list + per-endpoint expected shape; sensible defaults for public APIs.

## Status

Active.

## What you'll need

- Go 1.23+ to build; binaries ship for every major platform.
- Network access to the API under test.

## Where to get it

[github.com/jedi-knights/wireaudit](https://github.com/jedi-knights/wireaudit)
