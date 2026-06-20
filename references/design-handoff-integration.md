# Design handoff as an intermediate phase

If the project has a design stage prior to UI development (Figma, Claude
Design, other), add an intermediate phase with a letter suffix
(`phase-02b-design-handoff.md`) that accepts the designer's output and
wires it as mandatory input for the subsequent UI phases.

Without this explicit sub-phase, components come out inconsistent with
the approved design and rework piles up at the end.

> **Language**: this guide is in English for portability. The actual
> `phase-02b-*.md` you produce can be in whatever language the dev
> prefers.

---

## When to apply it

If all of these are true:

- There's a designer (human or AI) external to development
- The design is delivered as a bundle (Figma, Claude Design zip,
  mockups)
- UI phases will read that bundle as the source of truth

If there's no designer or the design happens inline with the code (the
dev decides aesthetics on the spot), skip this phase — add a couple of
lines in the master plan saying "aesthetics decided during UI phases"
and that's it.

---

## Naming and order

- Name: `phase-{NN}b-design-handoff.md` or similar
- Typical position: between Phase 2 (Foundation) and Phase 3 (first
  content or first page). That is, **after** having the technical shell
  (Radix/Tailwind/etc.) and **before** populating content
- The letter suffix (`02b`) guarantees order without renumbering

---

## Contents of `phase-{NN}b-design-handoff.md`

Specific template:

```markdown
# Phase {{NN}}b — Design handoff

> Master plan: [`00-overview.md`](./00-overview.md)
> Previous phase: [`phase-{{NN}}-{{name}}.md`](./phase-{{NN}}-{{name}}.md)
> Next phase: [`phase-{{NN+1}}-{{name}}.md`](./phase-{{NN+1}}-{{name}}.md)

## Objective

Receive the client-approved design bundle, extract it into a navigable
structure under `docs/design/`, and produce a MANIFEST.md that serves
as **mandatory input** for all subsequent UI phases.

At the end: any session touching UI components can consult
`docs/design/MANIFEST.md` for tokens, per-screen screenshots,
interaction patterns, and implementation notes.

## Prerequisites

- [ ] The design bundle is downloaded locally (zip, exported Figma
      folder, or similar)
- [ ] The client has approved this design as the official one for v1
- [ ] Phase {{NN}} (Foundation) is closed — the technical shell is up

## Closed decisions for this phase

- **Handoff folder**: `docs/design/` (not `apps/web/design/`, not
  `assets/design/`)
- **Raw bundle** (zip or equivalent) goes in `docs/design/bundle/` and
  lives in `.gitignore` if it's heavy. What DOES get committed is
  `docs/design/MANIFEST.md` and `docs/design/screenshots/`
- **UI phases** ({{NN+1}}, {{NN+2}}, ...) must read `MANIFEST.md`
  BEFORE implementing components. This will appear as a banner in each
  of their docs

## Detailed steps

### 1. Receive the bundle

{{How it's received — download URL, Drive folder, local zip, etc.}}

Place at `~/repos/{{project}}/docs/design/bundle/`.

### 2. Inspect the bundle

Identify:

- Token files (CSS vars, JSON, Style Dictionary, etc.)
- Per-screen screenshots (PNG / JPG)
- Manifest or index if it comes with one
- Production assets (logos, icons, illustrations)
- Pattern documentation (interactions, states, animations)

### 3. Extract screenshots to `docs/design/screenshots/`

Rename to `<page>-<state>.png` (e.g. `home-default.png`,
`home-hover-cta.png`, `service-detail-loading.png`).

### 4. Extract tokens to a code-consumable format

- CSS vars → `apps/web/src/theme/{{tokens}}.css` or equivalent
- If tokens arrive as JSON, decide whether to:
  - (Option A) generate `.css` in build via script
  - (Option B) convert manually once

### 5. Inventory assets

Move production assets (logos, icons) to `apps/web/public/assets/` or
equivalent. Keep originals in `docs/design/bundle/assets/` if weight
allows.

### 6. Write `docs/design/MANIFEST.md`

Structure:

```markdown
# Design Manifest — {{Project}}

## Tokens

### Colors
- `--brand-primary: {{#024596}}` — use: CTAs, links, accent
- `--brand-navy: {{#031A3D}}` — use: hero, footer, dark sections
- ...

### Typography
- Heading: {{Playfair Display}} — h1, h2, h3
- Body: {{Inter}} — general text
- Mono: {{system}} — code

### Spacing
- {{...}}

## Screens

### Home
- Screenshot: ![home](./screenshots/home-default.png)
- Layout: full-width hero → silver gradient divider → 3 service cards
  → testimonial → CTA section → footer
- Special states:
  - Hover CTA: ![home-hover-cta](./screenshots/home-hover-cta.png)

### About
- Screenshot: ![about](./screenshots/about-default.png)
- {{...}}

### Services listing
- {{...}}

### Service detail
- {{...}}

## Patterns

### Silver gradient (signature)
- {{description of the gradient, where it applies}}
- Recommended implementation: {{...}}

### PeakMark motif
- {{...}}

### Hairlines
- 1px rules with `--rule-dark: rgba(3,26,61,0.14)`
- Used for section separators

### Form states
- 7 states documented: idle, focus, validating, valid, invalid,
  submitting, success. See `./screenshots/form-states/`

## Implementation notes

- {{Technical decisions the design implies, e.g. "The silver gradient
  needs SVG, not pure CSS, for safari compatibility"}}
- {{...}}
```

### 7. Update subsequent phases

In every `phase-{{NN+1}}-{{name}}.md`, `phase-{{NN+2}}-{{name}}.md`,
etc. that touches UI, add as the first item in "Prerequisites":

```markdown
- [ ] Read [`../../docs/design/MANIFEST.md`](../../docs/design/MANIFEST.md)
      before implementing any component
```

And a banner at the start of "Detailed steps":

```markdown
> ⚠️ The JSX snippets in this phase are **indicative**. The source of
> truth for tokens, layouts, states, and patterns is
> `docs/design/MANIFEST.md`. If there's divergence, MANIFEST wins.
```

### 8. Update `CLAUDE.md`

Add to "Mandatory reading order":

```markdown
5. (If the phase touches UI) `docs/design/MANIFEST.md` — design tokens
   and patterns approved by the client
```

### 9. Update `.gitignore`

```
docs/design/bundle/
```

(Only if the bundle is heavy. If it's < 50MB, directly committable.)

## Files created or modified

### Created

- `docs/design/MANIFEST.md`
- `docs/design/screenshots/*.png`
- `apps/web/src/theme/{{tokens}}.css` or equivalent

### Modified

- `CLAUDE.md` — adds `docs/design/MANIFEST.md` to reading order
- `docs/plans/phase-{{NN+1}}-*.md`, `phase-{{NN+2}}-*.md`, ... — add
  the banner + MANIFEST prerequisite
- `.gitignore` — adds `docs/design/bundle/` if applicable

## Verification / definition of done

- [ ] `docs/design/MANIFEST.md` exists and covers tokens, screens,
      patterns, implementation notes
- [ ] `docs/design/screenshots/` has at least one image per screen
      mentioned in MANIFEST
- [ ] Critical tokens are extracted to a code-consumable format
- [ ] Subsequent UI phases have the banner + prerequisite
- [ ] `CLAUDE.md` references the MANIFEST

## Possible stumbles

- **Bundle with assets in weird formats** (e.g. PSD, AI): convert to
  PNG/SVG/WebP before committing. Note it in MANIFEST.
- **Tokens with values that don't fit the stack** (e.g. shadows with
  proprietary filters): document the best pure-CSS approximation in
  MANIFEST and note the divergence.
- **Screenshots with placeholder text** (lorem ipsum, "Page Title"):
  mark in MANIFEST that the content gets replaced by the real one in
  the corresponding phase.

## Phase closure — two mandatory commits

(Same format as any phase. See `references/phase-doc-template.md`.)
```

---

## How to wire it with subsequent phases

Every later UI phase must:

1. **List `docs/design/MANIFEST.md` as a prerequisite** in its checkbox
   list
2. **Have an explicit banner** at the start of "Detailed steps" saying
   "the snippets are indicative; MANIFEST wins"
3. **Verify visually** with the corresponding screenshot before closing
   the phase

Without these three, the handoff integration dilutes.

---

## Anti-patterns

- **Treating the bundle as ornament** — if the design isn't mandatory
  input in the UI phases, why receive it at all?
- **Writing a generic MANIFEST** ("use the bundle palette") — if it's
  not actionable, it doesn't apply
- **Forgetting the banner in UI phases** — without it, spawned sessions
  think the snippets are the truth and diverge from the design
- **Committing the raw bundle without extracting** — future Claudes
  won't open a 200MB zip. Extract what's worth, commit MANIFEST.
- **Rewriting MANIFEST in each UI phase** — MANIFEST is input, not
  output. If contradiction emerges, note it in CHANGELOG and decide
  with the user before modifying.
