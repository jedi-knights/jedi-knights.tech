---
title: "TOON"
description: "Implementations of TOON (Token-Oriented Object Notation, spec v4.1) in Go, Python, and Rust — plus a cross-format converter CLI. Same semantics across languages, same wire bytes."
date: 2026-12-25
---

## What this section is about

This part of the site covers our implementations of **TOON** — Token-Oriented Object Notation — across three languages, plus a CLI that converts between TOON and the two formats it's most often compared against (JSON and YAML). Everything here lives on [github.com/jedi-knights](https://github.com/jedi-knights) — most of it MIT-licensed; individual repos list their license.

The point of the library family is **wire compatibility across languages**. A TOON document produced by `go-toon` parses identically with `python-toon` and `rust-toon`. The bytes are the same; the semantics match. If you need a document that a Go service writes and a Python worker consumes, this family is the serialization layer that doesn't drift.

## A quick vocabulary for newcomers

- **TOON (Token-Oriented Object Notation)** — a serialization format aimed at being more compact than JSON, more typed than YAML, and more streaming-friendly than both. "Token-oriented" is the key phrase: a document is a sequence of tokens with explicit types, not a string that needs re-parsing to recover its shape.
- **Spec v4.1** — the version of TOON this family targets. The spec file is in each implementation's repo; breaking changes bump the major version.
- **Serialization** — turning an in-memory data structure into bytes you can write to disk or send over the wire. The inverse (bytes → structure) is deserialization. JSON, YAML, Protocol Buffers, MessagePack are all serialization formats.

## What's in this section

### The implementations

Three independent implementations against the same spec. The division of responsibility across the three is "same semantics, idiomatic surface per language":

- [**go-toon**](https://github.com/jedi-knights/go-toon) — Go implementation. `Marshal` / `Unmarshal`, streaming reader + writer, zero-allocation decoder paths where feasible.
- [**python-toon**](https://github.com/jedi-knights/python-toon) — Python implementation. `dumps` / `loads`, iterator-based streaming, typed via `typing.TypeAlias`.
- [**rust-toon**](https://github.com/jedi-knights/rust-toon) — Rust implementation. `serde` integration so `#[derive(Serialize, Deserialize)]` works on any `toon`-friendly struct.

### The converter

- [**toon-cli**](https://github.com/jedi-knights/toon-cli) — stdin / stdout JSON / YAML ⇄ TOON converter. Pipe-friendly, one binary, no runtime. The practical way to try TOON against a document you already have in JSON or YAML.

## Where this is going

The three implementations track the spec at lockstep — if the spec rev bumps, all three move in the same PR train. The converter picks up new type mappings as the spec adds them. We're tracking a v5 spec draft that adds a binary variant for the places TOON currently loses to MessagePack; when it lands, all three implementations will get a `BinaryWriter` variant with matching bytes.

Everything lives under [github.com/jedi-knights](https://github.com/jedi-knights).
