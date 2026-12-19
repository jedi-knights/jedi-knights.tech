---
title: "Holocron"
description: "A plain-English tour of Holocron — our Go-native message broker, its four client SDKs, and the live-updating dashboard that runs on top of it."
date: 2026-12-16
featured_image: "/images/gohugo-default-sample-hero-image.jpg"
menu: main
---

## What this section is about

This part of the site covers **Holocron** — a message broker we've built — along with the four client libraries that talk to it and the dashboard that watches it in real time. Everything here is free, open source, and lives on [GitHub](https://github.com/jedi-knights).

## A quick vocabulary for newcomers

- **Service** — a running program that does one thing: a web app, a payment processor, an analytics worker.
- **Event** — a fact worth announcing: *user signed up*, *order placed*, *sensor reading recorded*.
- **Message broker** — a middleman that lets one service announce an event and any number of others listen, without the announcer needing to know who's listening or whether they're online right now.
- **Topic** — a named channel on the broker. Services publish to a topic and read from a topic; think "named mailing list" for events.
- **Producer** — a service that publishes events to a topic.
- **Consumer** — a service that reads events from a topic. Many consumers can read the same topic at their own pace.
- **Distributed log** — the category of broker Holocron belongs to: events are appended in order, stored on disk, and any consumer can rewind to any past position and replay. The same category as Apache Kafka and NATS JetStream.

If you've used Kafka or NATS JetStream before, Holocron is the same shape — just smaller and easier to run.

## What's in this section

### The broker

- [**holocron**](holocron/) — the broker itself. One Go binary, per-partition strict ordering, Raft replication, TLS and mTLS, JWT auth with scoped ACLs, multi-tenant quotas, idempotent producers, consumer groups, a stream-processing DSL, an MQTT 5.0 adapter, a KV and object store, and a read-only inspection API. No JVM. No ZooKeeper. No operator.

### Client SDKs

Four hand-written clients, all targeting the same frozen wire v1 contract so the semantics match across languages.

- [**holocron-python**](holocron-python/) — Python SDK. Synchronous client (`publish` / `fetch` / `subscribe` / `high_water` / `create_topic`), typed, mypy-clean, tested on 3.11–3.13.
- [**holocron-typescript**](holocron-typescript/) — TypeScript SDK. Full wire v1 opcode coverage, idempotent producer, producer linger, consumer-group session with heartbeats and rebalance callbacks.
- [**holocron-dotnet**](holocron-dotnet/) — .NET SDK (netstandard8.0 and net9.0). Synchronous client, zero third-party runtime dependencies.

(The Go SDK ships inside the broker repository.)

### Observability

- [**holocron-ui**](holocron-ui/) — a read-only, real-time dashboard. Topics and partitions with high watermarks, a tail-following message browser, connection list, consumer-group membership and lag — all updating live over Server-Sent Events.

## How the pieces fit together

```
  producers ──▶  [ topic: orders ──▶ partition 0 ──▶ disk ]  ──▶  consumers
                                  └▶ partition 1 ──▶ disk ─┘
                                  └▶ partition 2 ──▶ disk ─┘
```

Your services use one of the SDKs to publish and consume. The broker stores events in order on disk. The dashboard watches it live without ever modifying anything.

## Where this is going

Holocron is in **alpha**. The wire v1 protocol is frozen — fields and byte values won't be recycled, and the SDKs track it — but on-disk segment format and operator surfaces may still change before v1.0. Jepsen-grade verification, published benchmarks, and per-partition Raft are on the broker's roadmap.

Everything lives under [github.com/jedi-knights](https://github.com/jedi-knights).
