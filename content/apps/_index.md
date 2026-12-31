---
title: "Apps"
description: "Consumer apps built on the Jedi-Knights platform — things you can tap on your phone that solve specific problems."
date: 2026-12-30
# Membership test: deployed, and usable by someone who does not write code.
# Where it is hosted is NOT part of the test — an earlier version of this
# comment said "path-mounted on the apex," which silently excluded The
# Cutline for living on thecutline.net. That was a fact about our routing,
# not about the product. The test still excludes the Holocron dashboard (a
# tool for engineers; its own section covers it) and /portal (the sign-in
# surface, not a product).
#
# Every bullet points at the write-up in this section, not at the product;
# each write-up links out to the live thing. Those live URLs are not
# uniform: /kickabout/ and /aurora/ are api-gateway routes to Fly apps
# rather than Hugo pages, which is why content/aurora/ was deleted in
# 75b2a96, while The Cutline is a separate domain entirely. Write-ups here
# are safe in all three cases — /apps/* is not routed and cannot collide.
---

Most of this site is tools for engineers. This section is the opposite end: apps for people who have never heard of OAuth 2.0 and don't need to. They sit on top of the platform documented everywhere else here — the services, the SDKs, the identity layer — but nothing about using them should make that visible.

- [**Kickabout**](kickabout/) — a pickup-soccer scheduler. Propose a few times, share a link in your group text, lock in the slot that works. No account for the players.
- [**Aurora**](aurora/) — a personal space for thought, journaling, and planning. Write a line and hit enter; expand it into a journal entry later, or turn it into a planned task. Three modes over one store, so nothing is captured twice.
- [**The Cutline**](cutline/) — a reader for college scores, schedules, and standings, with each sport judged by the number it is actually judged by: RPI for soccer, NET and Quadrants for basketball. No account, no paywall.

