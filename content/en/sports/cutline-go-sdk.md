---
title: "cutline-go-sdk — a Go client for The Cutline NCAA API"
description: "Go SDK for The Cutline — a read-only API over NCAA standings, scoreboards, conferences, player career journeys, and conference tournament brackets. OpenTelemetry-instrumented, small enough to read in one sitting."
date: 2026-12-25
tags: ["ncaa", "sports", "soccer", "go", "sdk"]
---

## What it is

**cutline-go-sdk** is the Go client for [The Cutline](https://thecutline.app) — a read-only API over NCAA standings, scoreboards, conferences, player career journeys, and conference tournament brackets.

The code is small enough to read in one sitting: one client, one options file, one resource file per API noun. Dependency surface is intentionally thin: `apperrors` from `go-platform` plus the OpenTelemetry API — no exporters, no gRPC, no transitive runtime dependencies.

## Who it's for

Go applications that want NCAA data: dashboards, Slack bots, newsletters, broadcast overlays, bracket predictors. If you're building something in Go that needs standings or scoreboards for NCAA soccer (and more sports as The Cutline covers them), this is the client.

## The smallest complete example

```go
package main

import (
    "context"
    "fmt"
    "log"
    "os"

    cutline "github.com/jedi-knights/cutline-go-sdk"
)

func main() {
    client, err := cutline.NewClient(
        cutline.WithAPIKey(os.Getenv("CUTLINE_API_KEY")),
    )
    if err != nil {
        log.Fatal(err)
    }

    standings, err := client.Standings.Get(context.Background(), cutline.StandingsParams{
        Sport:    "soccer-women",
        Division: "d1",
    })
    if err != nil {
        log.Fatal(err)
    }
    fmt.Printf("%d teams; leader: %s RPI %.4f\n",
        standings.Count,
        standings.Standings[0].TeamSlug,
        standings.Standings[0].RPI)
}
```

## Resources

Each resource is a field on the Client. Methods take `context.Context` first and return typed responses or typed errors.

| Resource | Methods | Tier gating |
|---|---|---|
| `client.Standings` | `Get` | Free |
| `client.Scoreboard` | `Day` | Free |
| `client.Conferences` | `List`, `Get`, `Tournament` | List/Get: Free; Tournament: Pro |
| `client.Teams` | `List`, `Get` | List: Free; Get: Developer |

Tier gating is enforced by the service; the SDK surfaces `cutline.ErrTierRequired` with the required tier when a call is above the key's plan.

## OpenTelemetry

Instrumented via the OpenTelemetry **API** package only. The SDK emits spans around each HTTP call with attributes describing the resource and params; the consumer's application wires the exporter. That split keeps the SDK's dependency surface flat and lets the consumer decide where traces go.

## Status

Active. Tracks the Cutline API as it ships.

## What you'll need

- **Go 1.23+**
- **A Cutline API key** from [thecutline.app](https://thecutline.app)

## Where to get it

[github.com/jedi-knights/cutline-go-sdk](https://github.com/jedi-knights/cutline-go-sdk)
