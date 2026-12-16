---
title: "holocron — a Go-native distributed-log message broker"
description: "An append-only, replayable message broker in a single Go binary — Kafka-shaped where it matters, smaller where it doesn't."
date: 2026-12-16
tags: ["holocron", "go", "message-broker", "distributed-log"]
featured_image: "/images/gohugo-default-sample-hero-image.jpg"
---

## What it is

**Holocron** is a message broker written in Go. Services publish events (a **producer** sends a key and some bytes to a named **topic**), the broker stores them in order on disk, and any number of **consumers** read them back at their own pace. Consumers can rewind to any past position, and a brand-new consumer can replay the entire history from the beginning.

The producer never needs to know who is listening, and a slow consumer can't slow the producer down.

This shape — an append-only, replayable, partitioned log of events — is called a **distributed log**. Apache Kafka, Redpanda, and the JetStream layer of NATS all live in this category.

## Who it's for

Teams running a handful of services that need to tell each other when things happen — and want a broker that runs as one binary instead of a cluster of components.

Three reasons to pick Holocron over the alternatives:

- **Operationally simple.** One Go binary. No JVM, no ZooKeeper-or-KRaft, no operator, no sidecar. Drop it on a host and it runs.
- **Real per-partition ordering.** Strict ordering is a broker primitive, not a thing publishers have to arrange. Records with the same key always land on the same partition and stay in order.
- **Kafka-shaped where it matters, smaller where it doesn't.** Topics, partitions, offsets, segments, consumer groups, replication, schema registry, stream-processing DSL — the primitives you actually use, in a project small enough to read end-to-end.

## What's shipped today

- **Core log** — topics, partitions, per-partition strict ordering, replayable consumers, disk-backed segmented log with sparse offset index, atomic recovery, time + size retention.
- **Wire protocol** — stable [wire v1 contract](https://github.com/jedi-knights/holocron/blob/main/docs/wire-v1.md); TCP, length-prefixed binary framing; full `produce` / `fetch` / `metadata` / `commit` / `create-topic` surface.
- **Clustering** — multi-node clusters with Raft leader election and replication.
- **Security** — TLS, optional or required client mTLS, mandatory inter-node mTLS, cert hot-reload on `SIGHUP`. JWT auth with operator-held Ed25519 keys or external OIDC (identity-platform-go / Auth0 / Keycloak). Scoped per-topic ACLs (produce / consume / admin).
- **Multi-tenancy** — account-scoped topics, per-account produce/fetch quotas, partition caps, on-disk byte caps.
- **Delivery guarantees** — idempotent producer with persistent broker-side dedup. Consumer groups with range-assignment rebalancing.
- **Cross-cluster replication** — mirror streams via pull or push, end-to-end TLS + JWT.
- **Higher-level stores** — KV and object store layered on compacted and chunked topics. Optional Confluent-shape schema registry.
- **Stream processing** — a DSL with stateful operators, windows, and joins.
- **Connector framework** — Connect-style source/sink connectors with reference implementations.
- **MQTT 5.0 adapter** — `holocrond --mqtt-listen :1883` — QoS 0/1/2, retained messages, shared subscriptions, session takeover, Will messages, `$SYS/broker/*` observability. Paho, mosquitto's clients, and HiveMQ connect without translation.
- **Read-only inspection API** — JSON over HTTP under `/api/v1`. The dashboard ([holocron-ui](/holocron/holocron-ui/)) builds on this.
- **Operator CLI** — `holocronctl` with full inspection and management, `--json` output everywhere.

## Client SDKs

Four hand-written clients targeting the same wire v1 contract:

- Go — in the broker repo
- [Python](/holocron/holocron-python/)
- [TypeScript](/holocron/holocron-typescript/)
- [.NET](/holocron/holocron-dotnet/)

## Status

Alpha. Wire v1 is frozen — fields and byte values will not be recycled. The on-disk segment format and the operator surfaces (`embed`, `holocronctl`) may still change before v1.0.

## What you'll need

- Go 1.23+ to build from source, or the published binary.

## Where to get it

[github.com/jedi-knights/holocron](https://github.com/jedi-knights/holocron)
