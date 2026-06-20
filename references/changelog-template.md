# Template — `CHANGELOG.md`

The `CHANGELOG.md` is the project's logbook. One entry per closed phase,
with fixed fields. It's not "release notes" for end users; it's a
learning record for the team (and for future Claude sessions).

**Critical rule**: `CHANGELOG.md` is updated in the **second commit** of
the phase closure. Never in the work commit. This separates functional
changes from administrative documentation.

> **Language**: this template is in English for portability. The actual
> `CHANGELOG.md` you produce can be in whatever language the dev
> prefers. Keep the section structure unchanged.

---

## Initial file — copy this template when creating the repo

```markdown
# Changelog

Development logbook for {{project name}}. One entry per closed phase,
with fixed fields. Custom format inspired by Keep a Changelog but
adapted to the phased flow in [`docs/plans/`](./docs/plans/).

Entries are ordered **reverse chronologically** (most recent on top).
Each phase closure adds its block following the "two commits" convention
(commit 1 = work, commit 2 = this entry).

---

<!-- PHASE ENTRIES START HERE -->
```

---

## Per-phase entry template

When closing a phase, copy this block to the top of `CHANGELOG.md` (just
below the `<!-- PHASE ENTRIES START HERE -->` marker).

```markdown
## Phase {{N}} — {{Short phase name}}

**Date**: {{YYYY-MM-DD}}
**Final commit**: `{{short hash of commit 1, e.g. a3f9e2b}}`

### Done

<!-- NOTE: what was actually done, in short bullets. Don't copy-paste
     the steps from phase-NN-*.md — summarize what was delivered. If a
     planned subtask wasn't done, say so in "Deviations". -->

- {{Deliverable 1}}
- {{Deliverable 2}}
- {{Deliverable 3}}

### Plan deviations

<!-- NOTE: what was done differently from how phase-NN-*.md said, and
     why. If there were no deviations, write "None" — don't omit the
     section. -->

- {{Deviation 1}} — {{short reason}}
- {{Deviation 2}} — {{short reason}}

Or if there were no deviations:

- None.

### Hot decisions

<!-- NOTE: decisions that were NOT in the plan but emerged during the
     phase and were closed in the moment. For each: which, why, what
     was discarded. If it affects future phases, repeat it in "Critical
     info for later phases". -->

- **{{Decision 1}}** — {{short reason}}. Discarded: {{alternative}}.
- **{{Decision 2}}** — {{short reason}}. Discarded: {{alternative}}.

### Stumbles and resolutions

<!-- NOTE: what went wrong during execution and how it was resolved.
     This is gold for the next Claude facing something similar. Don't
     filter by importance — even small ones count. -->

- **{{Stumble 1}}**: {{symptom}}. **Resolution**: {{what was done}}.
- **{{Stumble 2}}**: {{symptom}}. **Resolution**: {{what was done}}.

### Critical info for later phases

<!-- NOTE: the most important field of the entry. Anything a future
     session NEEDS to know to avoid tripping again or to understand the
     current state:
     - Credentials / secrets created (where they live, names, NOT values)
     - Naming decisions (slugs, ids, conventions)
     - Endpoints / URLs / external IDs
     - Stack changes vs the planned stack
     - Observed gotchas that aren't obvious from the code -->

- {{Critical fact 1}}
- {{Critical fact 2}}
- {{Critical fact 3}}

### Verification

<!-- NOTE: confirmation that the "Verification / definition of done"
     criteria from phase-NN-*.md passed. If any didn't pass, say so
     here explicitly. -->

- ✅ {{Criterion 1}} passed
- ✅ {{Criterion 2}} passed
- ⚠️ {{Criterion 3}} — {{note on why it partially passed or got deferred}}

### Notes for the next session

<!-- NOTE: optional. What the next phase should keep in mind. May be a
     concentrated repeat of "Critical info" or specific hints to start. -->

- {{Note 1}}
- {{Note 2}}
```

---

## Concrete example — fictional "Foundation" phase in a website

```markdown
## Phase 2 — Foundation (Radix Themes + palette + layout)

**Date**: 2026-04-15
**Final commit**: `8c4d2e1`

### Done

- Radix Themes installed and configured in `apps/web/src/main.tsx`
- Custom 12-step palette generated from `#024596`, exported as CSS vars
  in `apps/web/src/theme/marquez.css`
- Inter + Playfair Display fonts loaded via `<link>` (no self-host for
  Phase 1 simplicity)
- `Header`, `Sidebar`, `Footer` components scaffolded without content
  hydration (Phase 3 will hydrate them from the local CMS)
- Empty routes for Phase 4's 5 pages — `<Outlet />` only

### Plan deviations

- The dark version of the palette wasn't generated — the site is
  light-only per client decision confirmed at the start of the phase

### Hot decisions

- **Typography via `<link>`** — the plan didn't specify. Picked for
  Phase 2 simplicity. If Phase 9 (SEO) needs self-host for performance,
  we'll change it then.
- **`theme-marquez` class on `<body>`** — to alias `--accent-N` to
  `--brand-N`. Radix only accepts predefined accent names.

### Stumbles and resolutions

- **Yarn PnP broke `@radix-ui/themes`**: the package assumes
  `node_modules`. **Resolution**: `nodeLinker: node-modules` in
  `.yarnrc.yml`. Documented in CLAUDE.md "What you should NOT do".
- **Inter font display=swap produced FOUC**: visible in preview.
  **Resolution**: `display=optional` + fallback `system-ui`. Test in
  Phase 9.

### Critical info for later phases

- The `theme-marquez` class must go on `<body>` (not `<html>`) — if
  moved, every component using `var(--brand-9)` breaks
- The primary color token is `var(--brand-9)`, NOT `var(--accent-9)`
- Fonts are loaded globally — don't re-import in components
- The `@/` alias points to `apps/web/src/` (already configured in
  `vite.config.ts` and `tsconfig.json`)

### Verification

- ✅ `yarn build` passes without errors
- ✅ Header, sidebar, and footer render with the correct palette
- ✅ The 5 empty routes load (no 404, layout yes)
- ✅ Lighthouse Performance 100 on empty Home

### Notes for the next session (Phase 3)

- Phase 3 connects the local content: `Header` reads
  `SITE_SETTINGS.companyName`, `Sidebar` reads
  `SERVICES.filter(s => s.featured)`, `Footer` reads
  `SITE_SETTINGS.address`
- Lucide icons are already installed (came as a transitive dep of
  Radix); use `lucide-react` directly
```

---

## Golden rules

1. **One entry per phase, not per commit** — multiple commits inside a
   phase group into its single entry
2. **Hash of commit 1, not commit 2** — the administrative commit has
   no audit value; the work commit does
3. **Don't empty sections** — if "Deviations" or "Hot decisions"
   doesn't apply, write "None". Omitting makes it look unreviewed
4. **Critical info for later phases IS the most valuable section** —
   write it thinking of the next Claude arriving cold
5. **Don't rewrite past entries** — if you discover something new about
   a closed phase, note it in the **current** phase's entry as
   "Retrospective insight about Phase X"

## Anti-patterns

- **Empty or too-short entries** — if you say only "Done: phase 5",
  the next session learns nothing
- **Mixing Changes + Deviations** — they're different sections;
  keeping them separate helps scanning
- **Generic critical info** ("review the code") — be concrete: file
  paths, function names, IDs, observed gotchas
- **Forgetting commit 1's hash** — without it the entry loses half its
  value
- **Editing CHANGELOG inside commit 1** — breaks the two-commit
  convention and mixes docs with work
