# Product

<!-- impeccable:product-schema 1 -->

## Platform

web

## Users

Two co-primary audiences the site must serve without hiding either from the other:

- **Developers** who arrive via any of the public projects — the Neovim ecosystem, the Holocron message broker, the identity-platform-go reference, the Tools cluster (static analyzers, HTTP services, protocol audit, CI analytics), Chess, TOON, Workflows — and want to explore the work, read the writing, or learn from it. Most projects surfaced on the site are MIT-licensed. **Not all** — The Cutline platform (the `cutline` monorepo, the `wsoccer-stats` desktop viewer, and the hosted service at `thecutline.app`) and Aurora (the personal-productivity app) are commercial / source-available / not open-sourced. Per-repo LICENSE files are the source of truth; blanket license statements on the site should name any exceptions (currently: The Cutline family — `cutline` + `wsoccer-stats` — and `aurora`).
- **Tech + youth-sports collaborators** — community members, contributors, and parents who come for the sports-data work the collective publishes (ECNL / ECRL soccer MCP, NCAA stack) and the broader mission.

## Product Purpose

jedi-knights.tech is the home of the Jedi-Knights Collective: a community hub that actively recruits contributors around tools and writing built in the open across software — developer tools, platforms, plugins, sports-data servers, writing. Most shipped projects are MIT-licensed; a small commercial set (The Cutline family — the `cutline` monorepo, the `wsoccer-stats` desktop viewer, and the hosted service at thecutline.app — and Aurora, the personal-productivity app) is source-available but not open-sourced. Success is visitors who leave as contributors, collaborators, or users of the published work — not just as readers.

## Positioning

A tech collective founded from frustrations with the youth-sports experience that has grown into a build-in-the-open hub across many domains. The mix of (a) real shipped work across eight content sections — Neovim, Sports, Holocron, Identity, Tools, Chess, TOON, Workflows — **most** of it MIT-licensed, and (b) a youth-sports origin story preserved in context, and (c) a book-in-progress and ongoing blog, is what a neighboring product could not truthfully copy. Youth sports is **origin and one anchor**, not the current center of gravity. Open-source is the dominant practice; The Cutline is the named commercial exception (source-available, not open-sourced, under its own pricing).

## Operating Context

Visitors arrive from three main paths:

- **GitHub** — plugin repos under `github.com/jedi-knights/*` link back to the plugin pages under `/neovim/*`.
- **Blog and book readership** — the home page is blog-indexed; the book-in-progress lives under `/post/`.
- **Community/collective channels** — the About page is the recruiting surface and must support the "come join us" intent.

The site is a Hugo static build. Content authoring is single-author today (Omar Crosby); the design must still read as a community rather than a personal portfolio.

## Capabilities and Constraints

- **Stack:** Hugo static site generator. All design work emits Hugo-compatible layouts/partials/shortcodes. No SPA runtime, no Node-at-runtime dependency.
- **Theme:** Ananke is the incumbent theme and the incumbent visual world; preserve its look. Changes are refinements and extensions, not a replacement. The user confirmed this as a binding constraint.
- **Content preservation:** Every published post, the full Neovim section (10+ plugin pages), the About page, Contact page, and the book-in-progress chapters stay as factual content. Future work may re-present but must not delete.
- **Localization scaffold:** `content/en/` exists and i18n is present; design must not assume single-language.
- **Contact flow — undecided:** the `form-contact` shortcode in `content/en/contact.md` points at `https://example.com`. A real action target is not yet decided; future work must not fabricate one.
- **baseURL — undecided:** `hugo.toml` still has `baseURL = 'https://example.org/'`. The production URL is implied by the repo name (`jedi-knights.tech`) but not recorded here.

## Brand Commitments

- **Name:** The Jedi-Knights Collective.
- **Voice:** First-person plural ("we"), community-inviting. The youth-sports origin story is preserved as the About page tells it.
- **Site title (hugo.toml):** `The Jedi-Knights Collective`.
- **Hero imagery:** The Ananke `gohugo-default-sample-hero-image.jpg` default is currently cascaded across content; whether to replace it is undecided.

## Evidence on Hand

- **Shipped open-source work** under `github.com/jedi-knights/`: yoda.nvim (distribution), keymap-forensics.nvim, operator.nvim, vimhelp.nvim, python.nvim, pytest.nvim, invoke.nvim, go.nvim, go-task.nvim, with per-plugin pages at `content/en/neovim/*.md`.
- **Blog posts** under `content/posts/` and `content/en/post/`, including a chapter-indexed book-in-progress.
- **About page copy** at `content/en/about/index.md` carrying the collective's mission and origin story.
- **Not on hand:** testimonials, external press, user quotes, contributor roster, membership numbers, sponsor logos, or benchmarks. Future design must not fabricate any of these.

## Product Principles

1. **Dual-audience without silos.** Developers/Neovim readers and tech+youth-sports collaborators are co-primary; no surface may hide one from the other or force a visitor to pick a track at the door.
2. **Recruiting is visible.** The collective is actively taking contributors — the site shows ways to join and contribute, not only work on display.
3. **Real work anchors credibility.** The shipped OSS (Neovim plugin set, book chapters, posts) is the proof the mission is real. Aspirational copy without attached evidence reads as marketing; keep the two together.
4. **Hugo-native, content-first.** Content is the product. Any component or embellishment must still ship as a Hugo partial/shortcode with graceful no-JS fallback.
5. **Preserve prior work.** The existing collective framing, posts, Neovim section, book chapters, name, and voice are durable. Design iterates on them, not past them.
