---
title: "holocron-python — Python SDK for Holocron"
description: "A typed, synchronous Python client for the Holocron message broker — produce, fetch, subscribe, and manage topics from Python 3.11+."
date: 2026-12-16
tags: ["holocron", "python", "sdk"]
featured_image: "/images/gohugo-default-sample-hero-image.jpg"
---

## What it is

**holocron-python** is the official Python client for the [Holocron](/holocron/holocron/) message broker.

Once installed, Python applications can publish records to topics, consume from them, and manage offsets — the same shape as the Go SDK that ships in the broker repository.

## Who it's for

Python developers working with a Holocron broker — whether to emit events, consume streams, or build glue between services.

## What's shipped today

- Synchronous `Producer.send` over TCP — one record per call, returns the broker-assigned offset.
- `DefaultPartitioner` — FNV-1a 32-bit over the key, Go-compatible so Python and Go producers route identically.
- Pluggable `Partitioner` and `Transport` protocols for customization.
- Typed exception hierarchy mapped from broker status codes.
- Fully typed (`py.typed` marker), strict mypy clean.
- CI against Python 3.11, 3.12, and 3.13.

## What's coming next

Tracking the broker capability matrix:

- Batched producer (`PublishBatch` + linger window)
- Idempotent producer (per-partition sequence header stamping)
- LZ4 compression
- Rate-limit and `NotLeader` retry handling
- Consumer with per-partition offset tracking and rewind
- Consumer groups with range-assignment rebalancing
- TLS and mTLS support
- Schema registry client
- `asyncio` API alongside the synchronous one

## Status

Alpha. First PyPI release is `holocron-sdk` 0.1.0 — a synchronous client (`connect` / `publish` / `fetch` / `subscribe` / `high_water` / `create_topic`) tested byte-for-byte against the broker's wire v1 contract.

## What you'll need

- Python 3.11 or newer.
- A running [Holocron broker](/holocron/holocron/).

## Where to get it

[github.com/jedi-knights/holocron-python](https://github.com/jedi-knights/holocron-python)
