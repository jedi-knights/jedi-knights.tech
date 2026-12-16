---
title: "holocron-typescript — TypeScript SDK for Holocron"
description: "A TypeScript client for the Holocron message broker, with full wire v1 coverage, idempotent producer, producer linger, and a consumer-group session."
date: 2026-12-16
tags: ["holocron", "typescript", "sdk"]
featured_image: "/images/gohugo-default-sample-hero-image.jpg"
---

## What it is

**holocron-typescript** is the TypeScript client for the [Holocron](/holocron/holocron/) message broker. It mirrors the [Python SDK](/holocron/holocron-python/) and targets the same wire v1 contract — so a service rewritten from Python to TypeScript (or the reverse) sees the same semantics on the broker side.

## Who it's for

Node.js services — TypeScript or plain JavaScript — that need to produce events to Holocron topics or consume them.

## What's shipped today

- Full **wire v1 opcode coverage** — `publish`, `publishBatch`, `fetch`, `subscribe`, `commit`, `joinGroup`, `heartbeat`, `leaveGroup`, `metadata`, `highWater`, `createTopic`, `updateTopicConfig`, `deleteTopic`, `listTopics`, `listGroups`, `describeGroup`, `deleteGroup`, `listGroupOffsets`, `clusterStatus`, `clusterMembers`, `addVoter`, `removeVoter`, `listSegments`, `fetchSegmentChunk`.
- **Idempotent producer** — `idempotent: true` on connect gets you broker-side dedup via per-partition sequence headers.
- **Producer linger** — `lingerMs` on connect coalesces individual `publish` calls into a single batch inside the window.
- **Consumer groups** — `ConsumerGroupSession` tracks `(memberID, generation, assignments)` with a background heartbeat loop and auto-rejoin on rebalance. Exposes `onRebalance`, group-prefilled `commit`, and a `consume({ handler })` one-shot fetch + commit iterator.
- **Transports** — `connectTcp` and `connectTls` with handshake, frame reassembly, and per-connection request serialisation.
- **Partitioner** — Go-compatible FNV-1a 32-bit over the key; keyless records round-robin.
- **Wire primitives** — CRC32C (Castagnoli, Go-compatible), LZ4 decode on fetch, Reader/Writer helpers.
- **Typed error hierarchy** mapped from broker `Status` codes.
- **Byte-for-byte conformance** against the shared `wire-v1-fixtures.json`.

## Status

Pre-alpha. Built against the frozen wire v1 contract. Fixture-pinned conformance tests keep it in sync with the broker.

## What you'll need

- Node 20 or newer.
- A running [Holocron broker](/holocron/holocron/).

## Where to get it

[github.com/jedi-knights/holocron-typescript](https://github.com/jedi-knights/holocron-typescript)
