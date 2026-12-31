---
title: "Kickabout"
description: "A pickup-soccer scheduler built around the way group texts actually work. Propose a few times, share a link, lock in the winner — no account for your team."
date: 2026-12-30
tags: ["app", "soccer", "next.js", "go"]
---

**Live at [jedi-knights.tech/kickabout](/kickabout/).**

## What it is

Kickabout is a mobile-first web app for the person who keeps getting stuck coordinating a pickup-soccer session for ten teenagers whose availability shifts every week. You propose two or three candidate times inside the app, copy the share link into your existing group text, and watch your teammates tap in with yes / maybe / no. When the dust settles you tap the winning slot to lock it in, and anyone who reopens the link sees the final time.

The important thing Kickabout gets right is that your teammates never sign up for anything. They tap the link, enter a name and phone number, mark the times that work, and go. No app install, no password reset six weeks later, no account the host has to manage.

## Who it's for

The person wrangling the group text. In our tests that's usually one of three roles:

- **Team parents** scheduling weekly sessions for 10 teenagers whose availability shifts every week.
- **Pickup captains** running rec-league sessions with a rotating cast.
- **Coaches** finding the slot that actually works before booking the field.

If that is you — and you have been coordinating these by copy-pasting times into iMessage and tallying responses in your head — Kickabout is written for you. Players don't need to understand the tool; they just need to tap the link you sent.

## The problem it solves

There is a long list of scheduling tools (Doodle, When2Meet, Rallly, group-text polls). None of them were built for the specific loop pickup soccer lives inside, and three gaps compound into the thing that keeps falling back on manual group-text coordination:

**1. Accounts kill the response rate.** Doodle and When2Meet both ask teammates to click a link, land on a web UI that signals "this is a work tool," and figure out how to interact with a spreadsheet-shaped availability grid on their phone. For a parent trying to coordinate ten 14-year-olds, every extra friction point is a response that never comes. The right number of taps between "my friend shared a link" and "my availability is on record" is **four**: tap the link, type a name, type a phone, tap a slot. Most tools are at eight-plus.

**2. The invite lives in the group text, not an inbox.** Pickup soccer coordination happens in iMessage, WhatsApp, or Slack — never over email, never on a separate platform. A scheduling tool that doesn't unfurl nicely in a group chat and doesn't look at home when it opens is the wrong tool. Kickabout is designed around the fact that the share link is the entire UX for players, and it unfurls (OpenGraph preview) with the event title and location so the group-text thread tells you what you're being invited to before you tap.

**3. Counts without names leave both sides guessing.** When2Meet shows a heatmap of counts; Doodle shows a tally with an expandable name list. Neither surfaces the information the host actually needs inline — *who* is in for Sunday morning, so they can text the two people who haven't responded — or the social proof that moves a player off the fence, which is seeing that their friend is already going. Kickabout shows names under every slot on both sides of the flow: under each slot button on the responder page ("In: Jenn, Alex, Sam"), and under each heatmap row on the host dashboard, split into IN / MAYBE / OUT.

## How it works

The product is one loop, repeated weekly if you want it to:

1. **Propose a few times.** You open [jedi-knights.tech/kickabout](/kickabout/), sign in once (OIDC against this site's own identity platform), and name a session with two or three candidate slots. Optionally, you create a recurring **Group** so you don't re-enter the same ten phone numbers every week.
2. **Share the link.** You copy the share link out of the dashboard and paste it into your existing group text. The link carries a 50-bit random share token in the URL; that token is the only access control for players, and the OG preview on the thread shows the session title and location.
3. **Everyone taps in.** Teammates open the link on their phone, type a name and phone number, cycle each slot `tap → yes → maybe → no → tap`, and submit. A device cookie (`kickabout_pid`) is set so they can return later and the form is prefilled. Phone is the authoritative identity across devices; the cookie is a convenience on the same device.
4. **Lock in the winner.** You see a heatmap with name breakdowns per slot. Each slot row shows `✓ 3 ? 1 ✗ 0` with the three IN / MAYBE / OUT name lists directly underneath. You tap "Lock this slot" on the winner, and everyone who reopens the share link now sees the chosen time at the top instead of the form.

If you set up a group, the same roster carries forward and "schedule next session" from the group's page starts you on step 1 with the slot picker open.

## What the two sides see

On the responder side, players see a short mobile card: title, location, three slot buttons, a sticky Submit at the bottom. Each slot button carries a one-line peer caption — "In: Jenn, Alex, Sam" or "Maybe: Omar" — so you can tell at a glance whether a friend is already going. We deliberately don't show the OUT list on this side: naming people who turned down the invite reads as calling-out, which is the wrong social dynamic for a pickup game.

On the host side, the event-detail page shows the full heatmap with all three buckets. The host needs the complete picture — they need to know Alex said no so they can text him separately, and that Mon 6pm has zero responses so they can nudge the whole roster. The locked state carries a prominent pitch-green chip, and reopening voting is one tap away.

## Technical shape

Kickabout is one Fly.io machine running a Go API (`cmd/kickabout` on `:8080`) and a Next.js 16 frontend (`:3000`) side by side. The Go side owns the data and the share-token primitives; the Next.js side owns the UI and talks to the Go API over loopback. Postgres is Fly Managed Postgres; schema migrations run via the Go binary's own `migrate` subcommand as Fly's `release_command`.

| Layer | Stack |
|---|---|
| Frontend | Next.js 16 (App Router, React 19, Tailwind CSS 4, Auth.js v5) |
| Backend | Go 1.26, `net/http`, pgx + sqlc, goose migrations |
| Identity | OIDC relying-party to [`identity-platform-go`](/identity/identity-platform-go/) via Auth.js |
| Token verification | RS256 + JWKS fetched from `jk-api-gateway.fly.dev/.well-known/jwks.json` |
| Storage | Postgres 16 (Fly Managed) + `kickabout_pid` HTTP-only cookie for device-side prefill |
| Hosting | Fly.io (`jk-kickabout`), fronted by the shared [`api-gateway`](/services/api-gateway/) under `/kickabout` |
| Share-token entropy | 50 bits (10 chars of RFC 4648 base32, lowercase) |
| Rate limiting | Per-(share_token, client_ip) token bucket on the public responder surface, 1 req / 6s refill, burst 10 |

The repo is [`jedi-knights/kickabout`](https://github.com/jedi-knights/kickabout). Not open-sourced for now — it's running one small team's games today.

## Status

Deployed and in daily use by one youth-soccer group. Not yet a commercial product; roadmap and pricing are both open questions. If you want to try it for your own crew, [get in touch](/contact/).
