# Dockerfile for jk-apex (Fly.io) — multi-stage Hugo build + caddy static
# server. Deployed via `fly deploy -c fly.apex.toml`. See docs/portal-on-apex.md
# in jedi-knights/architecture for the trajectory.

# Build stage: fetch the pinned Hugo and compile the site.
# Version matches mise.toml + ci.yml (chore(mise): pin hugo 0.114.0 to match CI).
FROM alpine:3.20 AS build
ARG HUGO_VERSION=0.114.0

RUN apk add --no-cache ca-certificates curl git libstdc++ libc6-compat \
 && curl -fsSL \
      "https://github.com/gohugoio/hugo/releases/download/v${HUGO_VERSION}/hugo_extended_${HUGO_VERSION}_linux-amd64.tar.gz" \
    | tar -xz -C /usr/local/bin hugo

WORKDIR /src
COPY . .
RUN git config --global --add safe.directory /src \
 && hugo --minify

# Runtime: Caddy serves the compiled site over 6PN on :8080.
# Gateway (jk-api-gateway) routes http://jk-apex.internal:8080 for the apex
# catch-all under the portal-on-apex path mount.
FROM caddy:alpine

COPY --from=build /src/public /srv

EXPOSE 8080

# file-server auto-serves index.html + 404.html from the root.
CMD ["caddy", "file-server", "--root", "/srv", "--listen", ":8080"]
