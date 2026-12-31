---
name: The Jedi-Knights Collective
description: A warm, text-forward community hub built on Hugo + the Ananke theme (Tachyons CSS, Avenir + Athelas), extended with one terracotta accent (Terracotta Deep at rest, Honeyed Terracotta as hover lift) and tactile hover response.
colors:
  primary: "#c3663a"
  primary-deep: "#a2512a"
  masthead-black: "#000000"
  near-white: "#f4f4f4"
  light-gray: "#eeeeee"
  moon-gray: "#cccccc"
  dark-gray: "#333333"
  mid-gray: "#555555"
  light-silver: "#aaaaaa"
typography:
  display:
    fontFamily: "'Avenir Next', Avenir, 'Helvetica Neue', Helvetica, sans-serif"
    fontSize: "clamp(2.25rem, 2rem + 2.5vw, 5rem)"
    fontWeight: 200
    lineHeight: 1.25
    letterSpacing: "-0.01em"
  headline:
    fontFamily: "Athelas, Georgia, 'Times New Roman', serif"
    fontSize: "1.5rem"
    fontWeight: 100
    lineHeight: 1.25
    letterSpacing: "0em"
  title:
    fontFamily: "'Avenir Next', Avenir, 'Helvetica Neue', Helvetica, sans-serif"
    fontSize: "1.25rem"
    fontWeight: 400
    lineHeight: 1.25
  body:
    fontFamily: "'Avenir Next', Avenir, 'Helvetica Neue', Helvetica, sans-serif"
    fontSize: "1.25rem"
    fontWeight: 400
    lineHeight: 1.5
  label:
    fontFamily: "'Avenir Next', Avenir, 'Helvetica Neue', Helvetica, sans-serif"
    fontSize: "1rem"
    fontWeight: 400
    lineHeight: 1.25
    letterSpacing: "0.02em"
rounded:
  sm: "0.25rem"
  md: "0.5rem"
spacing:
  xs: "0.25rem"
  sm: "0.5rem"
  md: "1rem"
  lg: "2rem"
  xl: "4rem"
components:
  button-primary:
    backgroundColor: "{colors.primary-deep}"
    textColor: "{colors.near-white}"
    rounded: "{rounded.sm}"
    padding: "0.75rem 1.25rem"
    typography: "{typography.label}"
  button-primary-hover:
    backgroundColor: "{colors.primary}"
    textColor: "{colors.near-white}"
    rounded: "{rounded.sm}"
    padding: "0.75rem 1.25rem"
  button-ghost:
    backgroundColor: "{colors.light-gray}"
    textColor: "{colors.dark-gray}"
    rounded: "{rounded.sm}"
    padding: "0.25rem 0.5rem"
    typography: "{typography.label}"
  button-ghost-hover:
    backgroundColor: "{colors.moon-gray}"
    textColor: "{colors.dark-gray}"
    rounded: "{rounded.sm}"
    padding: "0.25rem 0.5rem"
  card:
    backgroundColor: "{colors.near-white}"
    textColor: "{colors.dark-gray}"
    padding: "2rem 1rem"
  nav-link:
    textColor: "{colors.near-white}"
    typography: "{typography.label}"
---

# Design System: The Jedi-Knights Collective

## Overview

**Creative North Star: "The Shared Clubhouse"**

The site is a lounge, not a portfolio. A place where Neovim hackers and the youth-sports-tech collective hang around the same long table — some drafting a plugin, some trading war stories, some leafing through the book-in-progress. The design is warm, inviting, and slightly playful without being cute, because the people inside are already serious about their craft; the room doesn't need to prove it for them.

The look rides on Ananke's defaults — black masthead, near-white body, Avenir + Athelas pairing, hairline separators — tightened with a single honeyed terracotta accent that only ever appears on interaction surfaces (links, button fills, hover states) and a tactile hover-lift that gives every pressable thing a tiny physical reaction. Elevation stays flat at rest; depth is earned by moving the mouse. The result reads as a well-kept clubhouse: nothing shiny, nothing corporate, but everything you touch acknowledges you.

**Key Characteristics:**

- One accent color, used sparingly on interactive surfaces only.
- Flat surfaces at rest; hover is where lift, shift, and dim happen.
- Two-face headline voice: Avenir for structural hierarchy, Athelas serif for editorial titles.
- Hairline separators do the work shadows would elsewhere.
- Measure-controlled long-form body text (~72 characters) sized up (1.25rem+) for a reading room feel.

## Colors

The palette is a near-white room with a black masthead, grey hairlines, and one warm interactive accent. Grey is the connective tissue; terracotta is the invitation.

### Primary

- **Terracotta Deep** (`#a2512a`): the system's single interactive accent in rest states — primary button fill, link color inside contained content regions (cards, forms, long-form notes), section accent rules. The rest-state choice is deliberate for WCAG AA compliance: `#a2512a` on `#f4f4f4` passes 4.5:1 for small-text body + near-white fill; `#c3663a` on the same background does not (3.6:1 on the fill, 4.0:1 on link text — impeccable critique 2026-12-24).
- **Honeyed Terracotta** (`#c3663a`): the hover and pressed state — brighter and warmer, the "lift" response. Also appears on the apex's content link hover (where the rest state is inherited body text). Never used as a persistent fill on large near-white surfaces.

### Neutral

- **Masthead Black** (`#000000`, Ananke `black`): header band, footer band, and strictly bounded "frame" elements. Not used for body text — pure black on near-white is harsher than the room wants; body copy uses `dark-gray`.
- **Near-White Body** (`#f4f4f4`, Tachyons `bg-near-white`): the global page background. Warmer than pure white — it carries the clubhouse mood before any accent arrives.
- **Light Gray Surface** (`#eeeeee`, Tachyons `bg-light-gray`): resting state of ghost buttons and inline token pills. Signals affordance without competing with the accent.
- **Moon Gray Edge** (`#cccccc`, Tachyons `moon-gray`): borders on ghost buttons, hover-surface of ghost buttons, dividers where a hairline (`b--black-10`) is too subtle.
- **Dark Gray Text** (`#333333`, Tachyons `dark-gray`): default body and article copy color. The reading gray, not black.
- **Mid Gray Text** (`#555555`, Tachyons `mid-gray`): secondary copy, timestamps, article subtitles, byline-weight text.
- **Light Silver** (`#aaaaaa`, Tachyons `light-silver`): the hero site title on the black masthead. Deliberately below full-white: the site name is present, not shouting.

### Named Rules

**The One Accent Rule.** The terracotta accent (Terracotta Deep #a2512a at rest, Honeyed Terracotta #c3663a on hover) appears on no more than one element per fold and never on more than 10% of any screen's pixel area. Its scarcity is what makes it an invitation instead of an alarm. The rest-state shade is WCAG AA-safe against near-white body text and primary-button fills; the hover-state shade is the brand's warmer "lift." Never used as a persistent fill on large near-white surfaces, borders, or decorative backgrounds.

**The Reading Gray Rule.** Long-form body copy is `dark-gray` (`#333`), not black. Pure black is reserved for the masthead band and decorative framing; typography never uses it.

## Typography

**Display / Nav Font:** Avenir Next, falling back through Avenir → Helvetica Neue → Helvetica → sans-serif (Ananke's default stack).
**Headline Font:** Athelas, falling back through Georgia → Times New Roman → serif.
**Label Font:** Avenir (same stack as Display).

**Character:** Avenir's geometric calm handles the structural chrome — site title, navigation, body copy, and labels. Athelas carries every editorial moment — article card titles, section names inside posts, book chapter headings. The split is strict, and it's the thing that gives a Hugo-default theme a point of view.

### Hierarchy

- **Display** (Avenir, 200, `clamp(2.25rem, 2rem + 2.5vw, 5rem)`, 1.25): the hero site title on the masthead. Thin-weight by design — the mass of the black band and the serif titles below do the shouting; the site name is poised, not loud.
- **Headline** (Athelas, 100, 1.5rem, 1.25): article card titles, section titles inside long-form posts (`## What it is`, `## Who it's for`). The serif is the reading signal.
- **Title** (Avenir, 400, 1.25rem, 1.25): sub-headlines and the few UI contexts where serif would feel off (e.g. section intros in About).
- **Body** (Avenir, 400, 1.25rem on large (`f4`) / 1rem on small (`f5`), 1.5, max-width `--jk-measure` / 52rem / ~72 characters): article copy, descriptions, hero intros. Long enough to feel generous, constrained to a comfortable measure. The home hero intro is the one deliberate exception, held at `measure-wide` (34em) so its left edge lines up with the doors grid beneath it.
- **Label** (Avenir, 400, 1rem, 1.25, 0.02em letter-spacing): navigation items, button labels, ghost-button inline tokens.

### Named Rules

**The Two-Face Headline Rule.** Avenir handles structural type (site title, nav, labels, body). Athelas handles editorial type (card titles, article headings). A page never mixes the two voices for the same role — serif is the editorial signal, and that signal is binary.

**The Thin-Weight Hero Rule.** The masthead site title is `fw2` (Avenir 200) and `light-silver`. Scaling it up or bolding it to "make it pop" is the exact move that ruins it. The emptiness around it is what makes the collective feel like a confident room instead of a billboard.

## Layout

The system is a centered single-column content measure sitting on a near-white page, with a full-bleed black masthead above and a long footer gutter below.

- **Masthead:** full-width black band (`bg-black`), centered content block (`tc-l pv3 ph3 ph4-ns`), responsive breathing room (`pb3-m pb6-l`).
- **Main content:** centered column at `w-100` with a measure of `mw8` (64rem) on wide viewports, `w-70-ns` inside the article wrapper so the content never pushes past a comfortable reading column even on desktop.
- **Breakpoints (Tachyons):** `-ns` = not-small (≥30em / 480px), `-m` = medium (30–60em), `-l` = large (≥60em / 960px). Design decisions follow Tachyons' naming; new code should prefer these over introducing custom breakpoints.
- **Rhythm:** padding/margin follow Tachyons' geometric scale (`pa3` = 1rem, `pa4` = 2rem, `pa5` = 4rem). Articles use `pv4` (2rem vertical) for breathing room; cards sit in `ph3 ph0-l` so mobile pads sides and desktop extends to the full measure.
- **Article card grid:** horizontal split at wide widths (`flex-column flex-row-ns`, `w-40-ns` image + `w-60-ns` text), stacked on mobile.
- **Footer gutter:** `pb7` (16rem bottom padding) on `main` — the empty space at the bottom of a scroll is deliberate, part of the room's ease.

### Named Rules

**The Measure-Wide Rule.** Long-form body content is constrained to a reading measure — `--jk-measure` (52rem, ~72 characters at the `f4` body size), applied via `.jk-prose` on a padded container or `.jk-measure` on an unpadded one. Expanding the measure "to use the space" breaks the reading experience and should be rejected regardless of viewport size.

The cap is **opt-in per container**, never a blanket descendant selector. It previously shipped as `article .lh-copy { max-width: 34em }`, whose specificity (0,0,1,1) silently outranked every Tachyons `mw*` utility (0,0,1,0) — so `/work/`, `/about/`, every section index and every project page rendered at 680px (~53 characters) no matter what width their template declared, and three separate attempts to widen them had no effect at all. A rule that overrides the layer above it is a rule nobody can see or debug.

The measure governs **prose only**. Navigation surfaces — the home-page doors, the destination list on a section index — are scanned rather than read, and take the container's full `mw8` width. See the Reading-vs-Scanning Rule below.

**The Reading-vs-Scanning Rule.** Prose and navigation share containers but not widths. Text that is read left-to-right gets the measure; a directory of destinations that is scanned gets the full width and a second column once there are enough entries that one column becomes a scroll. Use multi-column flow rather than a grid: entries vary from one line to five, and a grid quantizes them into rows as tall as the tallest cell, parking dead whitespace beside every short entry. Multicol balances by content height instead.

**The Whole-Group Rule.** Once a scanned list is divided under headings, the unit that flows into the second column is the **group**, never the entry. A heading only works as a grouping cue when the eye can see the extent of what it governs, and multicol balances by height — so it will cut a flat list at whatever point evens the columns out, stranding entries under the wrong heading. Give each group a wrapper element (the `group` shortcode) so `break-inside: avoid` has something to hold onto, and let the surrounding prose `column-span: all` at the measure so the columns read as a block of directory between two sentences. Opt in with `nav_groups: true`.

Vertical rhythm between groups belongs on the group box, never on the heading inside it: a heading's own top margin sits *inside* the box, so a group landing at the top of column two starts its text lower than one at the top of column one, and the two columns visibly fail to align.

## Elevation & Depth

Flat at rest, lifted on hover. No resting shadows anywhere. Depth is a reaction, not a style.

At rest, hierarchy is carried by (a) hairline separators (`bb b--black-10`), (b) type weight and family (Avenir vs. Athelas, 100 vs. 400), and (c) the black-masthead-on-near-white frame. On hover, elements earn a tactile response: small translate, small scale, or an opacity-dim, depending on the role.

### Shadow Vocabulary

Essentially empty. The system does not use `box-shadow` at any elevation. If a future interaction genuinely needs a shadow (e.g. a floating menu), it must be a single tightly-scoped rule and must still follow the "flat at rest" doctrine — the shadow only appears while the element is active.

### Named Rules

**The Flat-At-Rest Rule.** No `box-shadow` on resting surfaces. Depth cues are hairlines, type weight, and the masthead band. Shadows are a hover/active response at most.

**The Tactile Hover Rule.** Every interactive element reacts: links use `dim` (opacity 50%), buttons use `translateY(-2px)` + accent fill, cards use `grow` (`transform: scale(1.05)`). A stationary hover state is a bug in this system.

**Reduced-motion fallback.** Under `prefers-reduced-motion: reduce` the translate / scale lifts drop to `transform: none` and the state change is carried by the color / background shift alone (Terracotta on link hover, Honeyed-Terracotta fill on primary button, ghost-button background shift on moon-gray). The hover remains legible — feedback that confirms a user action never disappears — but the spatial depth cue, which only carries decoration, does. See the `@media (prefers-reduced-motion: reduce)` block at the bottom of `static/theme/jk.css`.

## Shapes

Mostly rectangular. Small radius where radius appears at all.

- **Resting cards and panels:** no radius. Articles are separated by hairlines, not rounded corners.
- **Pill buttons / ghost tokens:** `br2` = 0.25rem. Just enough softening to signal "interactive," not enough to feel like app UI chrome.
- **Images:** no radius. Hero images are full-bleed rectangles.
- **Borders:** 1px solid when used; `b--moon-gray` on ghost buttons, `b--black-10` on article hairlines. No thick borders.

### Named Rules

**The Rectangle-Default Rule.** Surfaces are rectangles. Radius is a signal specific to interactive chips, buttons, and tokens — 0.25rem max. Rounding article cards or image containers breaks the editorial feel.

## The Mark

The site has no logo and does not want one. Where an identity is needed at display size, a flush-left terracotta column stands in for it — see `static/images/og.svg`, where a 20px bar carries the masthead on its own.

The OpenGraph card is generated by `scripts/render_og.py` and never hand-edited. It obeys the Two-Face Headline Rule like any other surface — the thesis line is Athelas, the label, subline, and URL are Avenir Next — and every string is converted to outlines for the same reason the favicon's are. The first card shipped in Helvetica because it was rasterized on a machine with neither font installed, and a flat PNG gives no sign that it fell back.

That device does not survive a browser tab. At 16px a near-white ground dissolves into light browser chrome and leaves a stray terracotta tick, and a bar alone identifies nothing. So the favicon is the one place the system spends a real mark: **"JK" in Avenir Next Bold, near-white on a Terracotta Deep tile.**

- **Terracotta as a fill is deliberate here.** Elsewhere the accent is reserved for interactive surfaces, and Honeyed Terracotta is explicitly barred from persistent fills on large near-white surfaces. A 16px tile is neither large nor near-white, and the solid fill is what makes the icon findable in a crowded tab strip. The resting value `#a2512a` is used, not the hover value.
- **Sized for 32px, not 16px.** A 16 CSS-px tab favicon renders at 32 device pixels on any HiDPI display, which is where the two letters are actually read. Judging the mark at 16px alone rejects a monogram that is in fact crisp in practice.
- **The letterforms are outlines, not text.** An SVG favicon is rendered outside the page, so a live `<text>` element falls back to whatever font the viewer happens to have. The paths are extracted from Avenir Next Bold at build-authoring time and committed.

### Named Rules

**The Tab-Legibility Rule.** The mark is judged at 32 device pixels against both light (`#dee1e6`) and dark (`#202124`) browser chrome before it ships. Contrast comes from the tile, not from the letterforms — a mark that relies on a near-white ground disappears into light chrome, and terracotta-on-black goes muddy at tab size.

## Components

### Buttons

- **Shape:** `br2` (0.25rem) radius.
- **Primary (CTA):** Terracotta Deep fill, near-white text, 0.75rem × 1.25rem padding, Avenir label at 1rem. Hover shifts to Honeyed Terracotta (the brighter, warmer shade — a "lift" response) and translates up 2px. Rest-state color is the AA-safe shade; hover is the brand's warmer accent. Used for the single highest-priority action on a page (join the collective, contact, subscribe).
- **Ghost (default pill):** `bg-light-gray` fill, `b--moon-gray` 1px border, `dark-gray` text, 0.25rem × 0.5rem padding, `f7` (0.75rem) label. Hover swaps to `bg-moon-gray`. This is Ananke's native inline affordance and the de-facto pattern for tag, category, and "read more" links.
- **Link-as-button:** When a text link is doing the work of a button, it stays a text link — same color, `dim` on hover, no fill. The system prefers naked links until a real emphasis is warranted.

### Cards (article rows)

- **Corner Style:** no radius; separated by `bb b--black-10` 1px bottom hairline.
- **Background:** inherits page `bg-near-white`; the card itself has no fill.
- **Shadow Strategy:** none at rest; the hover state applies `grow` (`transform: scale(1.05)` on the inner image/link) for the tactile response.
- **Border:** hairline bottom only.
- **Internal Padding:** `pv4 ph3 ph0-l` (2rem vertical, 1rem horizontal on mobile, 0 on large where the article sits inside a centered column).
- **Layout:** `flex-column flex-row-ns` — stacked on mobile, 40% image / 60% text on desktop.

### Inputs / Fields

Not present in the current implementation beyond the contact form shortcode. When added, they should follow the component language: `br2` radius, `b--moon-gray` border, Avenir body-sized type, focus state dims the border toward `dark-gray` rather than applying a glow. No focus rings that compete with the accent.

### Navigation

- **Style:** horizontal flex row inside the black masthead, right-aligned on desktop (`flex-l justify-between`).
- **Typography:** Avenir label, `f5 f4-ns fw4` — 1rem mobile, 1.25rem desktop, regular weight.
- **Default / Hover / Active:** `white-90` at rest (rgba(255,255,255,0.9)), full `white` on hover. No underline. Active state is not currently distinguished; adding it should use the Honeyed Terracotta accent (a 2px bottom border or color shift), never a background fill.
- **Mobile:** nav items stack with `dib pr3` and wrap. There is no hamburger today.

### Signature Component — The Horizontal Post Card

The 40/60 image-text split with Athelas title, Avenir body preview, and a ghost "read more" pill at the bottom is the site's most repeated pattern. It appears on the home page, the Neovim index, and every list view. Preserve its proportions and separator rhythm exactly — this is the clubhouse's primary furniture.

## Do's and Don'ts

### Do:

- **Do** reserve Honeyed Terracotta for interaction surfaces only (link hover, primary button fill, accent rules). Limit to ~10% of any screen.
- **Do** use Athelas for article and card titles; Avenir for structural type (site title, nav, labels, body).
- **Do** use `dark-gray` (`#333`) for body copy — not pure black.
- **Do** separate cards with hairline rules (`bb b--black-10`), not shadows or boxed containers.
- **Do** give every interactive element a hover reaction: `dim`, `grow`, or `translateY(-2px)` depending on role.
- **Do** keep the masthead site title at thin weight (`fw2`) and light-silver color; let the room around it carry the presence.
- **Do** cap long-form body content at `--jk-measure` (~72 characters) regardless of viewport width, using `.jk-prose` / `.jk-measure` on the container that owns it — never a descendant selector that overrides the template's own width utility.
- **Do** give scanned navigation lists the container's full width, and a second column once they are long enough to become a scroll.
- **Do** ship new components as Hugo partials/shortcodes with no-JS fallbacks (no SPA primitives).

### Don't:

- **Don't** use Honeyed Terracotta for backgrounds, borders, large surfaces, or decorative fills. It is an interactive signal, not a brand color field.
- **Don't** add resting shadows to cards, buttons, or surfaces. Flat at rest is a rule, not a default.
- **Don't** introduce purple/violet/cyan gradients, hero gradient blobs, floating app-screenshot mocks, isometric illustration, or abstract 3D shapes. These read as corporate SaaS tropes and the brief rejects them.
- **Don't** use hand-drawn mascot art, Memoji-style avatars, Notion-emoji decoration, or startup-illustration humans. Imagery is photography, screenshots of real work, or restrained geometric art.
- **Don't** round article cards, hero images, or large panels. Radius is for buttons and inline tokens only, and even there stays at `br2` (0.25rem).
- **Don't** mix Athelas serif and Avenir sans within one role. Headlines are serif; structural chrome is sans — never both on the same card.
- **Don't** replace the horizontal post-card layout with a tile grid, magazine mosaic, or masonry. The 40/60 split with hairline separators is the signature pattern.
- **Don't** fabricate testimonials, member counts, contributor lists, press mentions, or sponsor logos. PRODUCT.md records none, so the visual system never implies any.
