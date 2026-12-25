---
title: "Identity"
description: "A plain-English tour of identity-platform-go — our reference OAuth 2.0 / OpenID Connect platform in Go — and the metering plane that pairs with it."
date: 2026-12-25
---

## What this section is about

This part of the site covers **identity-platform-go** — a reference OAuth 2.0 and OpenID Connect platform we've built in Go — and **jk-metering**, the billing shim that converts the platform's audit events into Lago usage events. Everything here lives on [GitHub](https://github.com/jedi-knights) — most of it MIT-licensed; individual repos list their license.

The platform exists because most OAuth tutorials ship one grant type and stop; most production implementations are too large to read end-to-end. This one sits in between: small enough to read on a laptop in an afternoon, complete enough that the hard parts — PKCE, key rotation, token introspection and revocation, refresh-token rotation with replay detection, RBAC — are all present with Architecture Decision Records that explain each choice.

## A quick vocabulary for newcomers

- **OAuth 2.0** — the standard that lets an app get a token to act on behalf of a user or client, without the app ever seeing the user's password. Sign-in with Google, sign-in with GitHub, almost every "Connect your account" button in modern software goes through an OAuth flow.
- **OpenID Connect (OIDC)** — a thin identity layer that sits on top of OAuth. OAuth answers "is this token allowed to do X?"; OIDC answers "who is this token for?"
- **JWT (JSON Web Token)** — a token encoded as three Base64 segments. Header, payload, signature. Readable without the key, verifiable with it.
- **JWKS (JSON Web Key Set)** — a public endpoint listing the signing keys an authorization server is currently using. Clients fetch it, trust it, and verify tokens against it.
- **PKCE (Proof Key for Code Exchange)** — a hash-based extension that stops authorization-code interception in public clients (mobile apps, SPAs). `S256` is the only variant real deployments should accept.
- **Token introspection** — a server endpoint a protected API can ask: "is this token still valid?" The answer must be `200 { "active": false }` for bad tokens, not an error.
- **Scope** — a space-separated string on the token saying what it is allowed to do (`read`, `write`, `admin`). Every protected endpoint checks the scope before honoring the request.
- **ADR (Architecture Decision Record)** — a short document explaining why a specific design choice was made, so a future contributor can judge whether the reasoning still holds.

If you've integrated with Auth0, Keycloak, or Okta, you've used all of these without seeing them. This section is those parts, taken out of the black box.

## What's in this section

### The platform

- [**identity-platform-go**](identity-platform-go/) — the platform itself. Eight Go services covering the authorization server, user store, client registry, token introspector, policy engine, sign-in UI, entitlements, and a protected example API. Every service is independently deployable with its own database; the dependency direction is enforced per-service by hexagonal architecture. In-memory adapters for zero-dependency local runs; Redis + PostgreSQL for production. Deployed on Fly.io.

### The metering plane

- [**jk-metering**](jk-metering/) — the billing shim. Two binaries from one repo: a **worker** that polls `audit_events` from `go-platform/audit/durable` and pushes each to Lago's Event API; an **ingest** HTTP entry point so web apps and SPAs can emit billable events without importing the audit library. End-to-end exactly-once comes from two dedupes — the worker marks `consumed_at` on success, Lago dedupes by `transaction_id` on retry.

## How the pieces fit together

```
  services  ──▶  auth-server  ──▶  token ──▶  protected APIs
                  │                             │
                  └── audit_events (durable) ──┘
                                │
                                ▼
                       jk-metering (worker)
                                │
                                ▼
                            Lago (usage + billing)
```

Protected APIs use the platform's JWKS to verify tokens. Every grant and every introspection hits the durable audit sink. The metering worker reads from the same sink and forwards to Lago as usage events, so the billing pipeline cannot have gaps.

## Where this is going

identity-platform-go is **reference-grade**: the RFCs that matter for a production deployment are covered, and every non-obvious design choice has an ADR. The next directions are expanding the UI's device-approval flows, adding the browser-side session hardening tracked in open issues, and growing the SAML-bearer and JWT-bearer surfaces.

jk-metering is in production for the first platform-tier customers, with the worker and ingest paths deployed to Fly.io as separate apps.

Everything lives under [github.com/jedi-knights](https://github.com/jedi-knights).
