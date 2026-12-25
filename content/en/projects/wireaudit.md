---
title: wireaudit
description: Standalone CLI that probes a live HTTP/HTTPS API and reports RFC 9110/9111/9112 protocol-conformance findings.
tags: [http, conformance, cli, testing]
weight: 100
links:
  - label: wireaudit
    url: https://github.com/jedi-knights/wireaudit
---

A standalone CLI that probes a live HTTP / HTTPS API and reports RFC 9110 / 9111 / 9112 protocol-conformance findings — the quiet class of problems (cacheability headers that don't agree, status codes with the wrong body shape, framing edge cases) that unit tests never catch because they only show up on the wire. Point it at a URL, read the findings, fix the ones that matter.
