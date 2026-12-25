---
title: "identity-platform-go — a reference OAuth 2.0 / OIDC platform in Go"
description: "Eight small services you can run on a laptop and read in an afternoon each — PKCE, JWKS, introspection, revocation, and refresh-token rotation, all present and explained in ADRs."
date: 2026-12-25
tags: ["identity", "oauth", "oidc", "go", "hexagonal"]
---

## What it is

**identity-platform-go** is a reference OAuth 2.0 and OpenID Connect platform written in Go, split into eight services you can run on a laptop and read in an afternoon each.

If you've integrated an app with Auth0, Keycloak, or Okta, you've used a token endpoint, a JWKS URL, and an introspection endpoint — but they were black boxes. This repository is those parts, broken out so you can start them locally and read how each one works.

## Who it's for

Two audiences:

- **Developers learning OAuth / OIDC properly.** Most tutorials ship `client_credentials` and stop. Real deployments need PKCE, refresh-token rotation with replay detection, introspection that answers `200 { "active": false }` for bad tokens, revocation that is idempotent, RS256 signing with a published JWKS and a key-rotation window, and constant-time secret comparison. All of these are here, implemented plainly, with an ADR explaining each choice.
- **Teams who need a working reference** to compare against before buying a hosted identity vendor or deploying Keycloak. Running this locally and reading the services top-down gives you the vocabulary to evaluate what a vendor is actually offering.

## What's shipped today

### The eight services

- **`auth-server`** — the authorization server. Issues tokens, validates PKCE, rotates keys, handles revocation, implements the grant types below.
- **`identity-service`** — the user store. Sign-up, email verification, password reset over SMTP, user-profile reads.
- **`client-registry-service`** — dynamic client registration. Every OAuth client the platform knows about, with the scopes it's allowed to request.
- **`token-introspection-service`** — the introspection endpoint a protected API can ask whether a token is still active.
- **`authorization-policy-service`** — RBAC policy evaluation. Independent of the authorization server, so policy changes don't require a server restart.
- **`login-ui`** — the sign-in surface. Sign-up, email verification, password reset, device-approval flows, and billing screens.
- **`entitlements-service`** — per-user entitlements ("this user has access to feature X").
- **`example-resource-service`** — a protected example API that uses the JWKS to verify tokens and the policy service to decide access. The test subject.

### The OAuth / OIDC coverage

- **Grants:** `client_credentials`, `refresh_token`, `authorization_code` with mandatory PKCE (`S256` only — `plain` is rejected), device authorization, token exchange, JWT-bearer and SAML-bearer assertions.
- **OIDC Core:** ID tokens, `/userinfo`, discovery metadata, JWKS.
- **Advanced:** token introspection (RFC 7662), revocation (RFC 7009), DPoP proof-of-possession (RFC 9449), pushed authorization requests (RFC 9126), rich authorization requests (RFC 9396).
- **Signing:** RS256 with a published JWKS and a three-key rotation window — `previous`, `current`, `next`.
- **Scope enforcement:** scopes are limited to what each client is registered for; asking for a scope outside the client's registration returns `invalid_scope`.

The full RFC coverage table lives in the repo's `CLAUDE.md`.

### The architecture

Every service is **hexagonal**. The dependency direction (`cmd` → `application` → `domain`; `adapters` → `ports`; nothing in `domain` imports `adapters`) is enforced by convention and documented in [Architecture Decision Records](https://github.com/jedi-knights/identity-platform-go/tree/main/docs/adr).

Each service has **in-memory storage** for zero-dependency local runs and **Redis + PostgreSQL adapters** for production. Swapping `METERING_STORE_BACKEND=memory` for `postgres` changes nothing about the application logic.

Services are **stateless**, so each runs as two or more replicas with no single point of failure. Deployment is Docker Compose for local use; Fly.io private apps for production, with the Caddy apex in front routing `/.well-known/jwks.json`, `/oauth/*`, `/portal/*`, and the protected-API paths to the right internal address.

## The smallest complete example

Start the authorization server with a development client, then ask for a token.

```bash
AUTH_DEV_SEED_CLIENTS=true AUTH_DEV_CLIENT_SECRET=dev-secret task run:auth-server &

curl -s -X POST http://localhost:8080/oauth/token \
  -d grant_type=client_credentials -d client_id=dev-client \
  -d client_secret=dev-secret -d scope=read
```

```json
{
  "access_token": "eyJhbGciOiJSUzI1NiIs...",
  "token_type": "Bearer",
  "expires_in": 300,
  "scope": "read",
  "refresh_token": "11972ee0ed48548809d0214fc858ca17"
}
```

That one request bought you an RS256 JWT with a `kid` matching what `/.well-known/jwks.json` lists; a token you can introspect and revoke; a scope limited to what `dev-client` may have (ask for `admin` and get `invalid_scope`); and `Cache-Control: no-store` + `Pragma: no-cache` on the response.

## Status

**Reference-grade.** The RFCs that matter for a production deployment are covered; every non-obvious choice has an ADR. The on-disk schemas and the UI surfaces may evolve as the open issues close.

## What you'll need

- **Go 1.26+** (see `go.work`)
- **[Task](https://taskfile.dev/)** for the `task run:*` commands
- **Docker** with the Compose plugin for the full stack and the acceptance suite
- **golangci-lint v2.15.0** for `task lint` (the version CI pins)

## Where to get it

[github.com/jedi-knights/identity-platform-go](https://github.com/jedi-knights/identity-platform-go)
