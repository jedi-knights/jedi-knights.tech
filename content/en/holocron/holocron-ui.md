---
title: "holocron-ui — a real-time dashboard for a running Holocron broker"
description: "A read-only dashboard: topics and partitions, a tail-following message browser, connections, and consumer-group lag — all updating live."
date: 2026-12-16
tags: ["holocron", "dashboard", "observability"]
featured_image: "/images/gohugo-default-sample-hero-image.jpg"
---

## What it is

**holocron-ui** is a read-only, real-time dashboard for a running [Holocron](/holocron/holocron/) broker. It shows topics and their partitions, the messages in any partition, the connections producing and consuming, and consumer-group membership and lag — all updating live.

Read-only by construction: the dashboard calls only `GET` endpoints on the broker's inspection API. It cannot publish, delete, or modify anything.

## Who it's for

Operators and developers running a Holocron broker who want eyes on what's happening right now — what topics exist, what offsets have been produced, who's reading them, and how far behind consumer groups are.

## What it shows

- **Overview** — stat tiles for topics, partitions, open connections, and dropped events. A card for the broker itself — status, leader, wire version, listener, event subscribers, and the capabilities it advertises.
- **Topic detail** — per-partition high watermarks and a **tail-following message browser** that pages back through the log. Keys and values decode from base64; non-UTF-8 payloads fall back to a hex view. The caption `offsets N–M of H` always names the window you're looking at.
- **Record detail** — click any row to expand a drill-down panel. JSON values parse; nested JSON strings unwrap recursively (so the Schema Registry's `{"schema": "{\"type\":\"record\",…}"}` shape becomes a readable tree, no surviving `\"` escapes). Non-JSON stays raw. Tombstones say what they are.
- **Consumer groups** — membership and per-partition lag. Which groups exist, who's in them, how far behind they are.

## How it talks to the broker

The broker exposes an authenticated read-only inspection API (`holocrond --admin-listen :9094`) — JSON over HTTP under `/api/v1`, GET-only by construction, account-scoped, gated on the `admin` JWT scope. The dashboard subscribes to its Server-Sent Events channel for live updates and falls back to polling if the broker doesn't advertise the `events` capability.

## Status

Built against the broker's stable inspection API. Docker compose brings up the broker and the dashboard in one command.

## What you'll need

- A running [Holocron broker](/holocron/holocron/) with its inspection listener enabled.
- Node 20 or newer (or the Docker image, when published).

## Where to get it

[github.com/jedi-knights/holocron-ui](https://github.com/jedi-knights/holocron-ui)
