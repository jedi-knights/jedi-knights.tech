---
title: "holocron-dotnet — .NET SDK for Holocron"
description: "A .NET 8 and .NET 9 client for the Holocron message broker, published to NuGet, with zero third-party runtime dependencies."
date: 2026-12-16
tags: ["holocron", "dotnet", "sdk"]
featured_image: "/images/gohugo-default-sample-hero-image.jpg"
---

## What it is

**holocron-dotnet** is the .NET client for the [Holocron](/holocron/holocron/) message broker. It lets .NET applications produce records to topics, consume from them (individually or as part of a consumer group), and manage offsets — the same shape as the Go and Python SDKs.

## Who it's for

.NET developers working with a Holocron broker — services, background workers, or anything that needs to emit or consume events in a .NET stack.

## What's shipped today

- Synchronous `Client` over TCP or TLS.
- Wire v11 encoder/decoder (per-frame reqID) — byte-identical to the Go reference.
- Typed exception hierarchy mapped from broker status codes.
- Byte-for-byte conformance tests against the vendored `wire-v1-fixtures.json`.
- Multi-target `net8.0` + `net9.0`, nullable reference types, warnings-as-errors.
- **Zero third-party runtime dependencies** (SourceLink is build-only).

## Status

Alpha. First cut of the .NET SDK — `Connect` / `Publish` / `Fetch` / `Subscribe` / `HighWater` / `CreateTopic` plus consumer-group coordination. Mirrors `holocron-python` 0.1.0 scope.

## What you'll need

- .NET 8.0 or 9.0.
- A running [Holocron broker](/holocron/holocron/).

## Install

```bash
dotnet add package Holocron.Sdk
```

## Where to get it

[github.com/jedi-knights/holocron-dotnet](https://github.com/jedi-knights/holocron-dotnet)
