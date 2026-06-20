---
name: phased-project-development
description: |
  Structures non-trivial software projects as a series of discrete phases with
  explicit planning, versioned docs, and execution in independent spawned
  sessions. ALWAYS use this skill when the user wants to kick off a new
  non-trivial project, mentions "phases", "roadmap", "step-by-step plan",
  "full plan", "spec", "structure the project", "how do I tackle this", or
  when you're about to produce more than three chained deliverables where
  each depends on the previous one — even if the user doesn't explicitly say
  "phases". It also applies when the user has a product or system idea and
  doesn't know where to start, when work will span several services or
  modules in order, when a single session won't fit all the work, or when
  the risk of divergence between parts of the project is high. Covers the
  full lifecycle: discovery conversation (which concretizes the project type
  before any planning), master plan, phase docs with typed sections,
  CLAUDE.md as entry point with mandatory reading order, per-phase
  CHANGELOG, check-only pre-commit hooks (per stack: husky for Node, the
  pre-commit framework for Python, plain git hooks for anything else),
  cross-phase audits when pivots happen, and optional design handoff as an
  intermediate phase. Especially
  useful for websites, end-to-end products, large migrations, massive
  refactors, libraries from scratch, distributed services, or any project
  where the context won't fit in a single session.
---

# phased-project-development

A complete methodology for developing software projects as discrete phases,
each executed in a self-contained spawned session. Reduces the risk of
divergence between parts of the system, keeps the context window
manageable, and produces actionable documentation as a natural by-product
of the work.

## Language of the planning artifacts

The skill itself (this `SKILL.md`, the reference templates, the assets) is
written in English so it ships portable across teams.

**The docs the skill helps the dev produce — `CLAUDE.md`, `00-overview.md`,
each `phase-NN-*.md`, `CHANGELOG.md`, the spawn prompts — can be written in
whatever language the dev prefers.** Match the language the user is using
in the conversation. If they switch mid-project, keep new docs in the new
language but don't retroactively retranslate the closed ones (the git
history pinned them in their original language for a reason).

When you copy a template from `references/`, treat the structure (sections,
fields, ordering, "two-commit closure" convention) as language-neutral
contract, and translate only the prose and placeholders. The
`<!-- NOTE: ... -->` blocks are guidance for you while filling the
template; remove them after adapting.

## When to activate this skill

Activate it confidently when:

- The user describes a product or system idea and needs structure before
  coding
- The work description suggests more than one session (multiple services,
  multiple modules, multiple pages, migration with cutover, refactor across
  several layers)
- There are pending decisions worth closing **before** touching code
  (stack, infra, design, integrations)
- The user says things like "phases", "stages", "roadmap", "spec", "plan",
  "I don't know where to start", "what order do we follow", "how do we
  structure this"
- You sense that without an explicit method the project will diverge
  across conversations

Don't activate the skill for obvious one-shot tasks (a bug fix, a short
script, an isolated question). If you're on the fence, offer the user a
brief Phase 0 kickoff and let them decide whether to continue or go
straight to code.

## Philosophy in one sentence

**Discrete phases + isolated sessions + docs as contract.** Each phase
enters a fresh session, reads a self-contained brief, leaves two commits
(work + changelog), and hands off to the next with notes on what was
learned. The plan lives in `docs/` and is the single coordination point
between sessions.

## Expected outputs when planning closes

```
<project-root>/
├── CLAUDE.md                          Mandatory entry point for any session
├── CHANGELOG.md                       One entry per closed phase
├── docs/
│   └── plans/
│       ├── README.md                  Navigable phase index
│       ├── 00-overview.md             Master plan
│       ├── phase-00-discovery.md      (often merged into 00-overview)
│       ├── phase-01-foundation.md
│       ├── phase-02-…
│       ├── phase-02b-design-handoff.md   (optional, see design-handoff-integration.md)
│       └── phase-NN-…
└── <pre-commit hook>                  Check-only: format check + lint + typecheck + build
                                       — exact location/format depends on stack:
                                         Node    → .husky/pre-commit
                                         Python  → .pre-commit-config.yaml
                                         Other   → .git/hooks/pre-commit
                                       See assets/pre-commit/README.md for the picker.
```

## High-level workflow

Five methodological phases. Details in `references/workflow.md` — open it
before planning with a new user.

1. **Discovery (Phase 0)** — open conversation to concretize project type,
   stack, infra, business constraints, design, deadlines. **No planning
   is possible without this phase.** Closes with a summary the user
   approves.
2. **Master plan (Phase 1)** — write `docs/plans/00-overview.md` with
   stack, architecture, closed decisions, numbered list of upcoming
   phases, non-blocking open decisions. Template in
   `references/master-plan-template.md`.
3. **Phase decomposition (Phase 2)** — one `phase-NN-name.md` per
   implementation phase, all with the same typed structure. Template in
   `references/phase-doc-template.md`.
4. **Per-phase execution (Phases 3..N)** — for each phase, spawn a fresh
   session with a self-contained prompt. Prompt template in
   `references/phase-spawn-prompt-template.md`. The session executes,
   closes with two commits, and passes notes to `CHANGELOG.md`.
5. **Plan maintenance** — when something pivots mid-project (stack
   change, vendor change, decision reversed), run the audit in
   `references/cross-phase-audit-checklist.md` before continuing.

## Non-negotiable conventions

These conventions are the contract. If you relax them, the methodology
loses robustness. If your project genuinely needs to relax one, write
down why in `00-overview.md` and keep them in their original form at
least until the first deviation proves itself a real improvement.

### Phase numbering

- `phase-NN-name.md` with two-digit padding (`02`, not `2`). This
  guarantees correct lexicographic ordering once you go past nine phases.
- Intercalated phases use a letter suffix: `phase-02b-design-handoff.md`
  sorts between `02` and `03`. Renumbering existing phases to insert a
  new one is wasted work and breaks links.
- The name after `NN` is short, descriptive kebab-case:
  `phase-04-static-pages.md`, not
  `phase-04-implement-the-static-pages-and-routes.md`.

### Two commits per phase closure

Every phase closes with exactly two commits in this order:

1. **Commit 1 — work** — the actual changes for the phase. **Does NOT
   include `CHANGELOG.md`.** Descriptive message, e.g. `feat(services):
   add service listing and detail pages (Phase 5)`.
2. **Commit 2 — administrative closure** — `CHANGELOG.md` only, with
   the closing entry. Fixed message: `chore(changelog): close phase N`.

This separation has three benefits: the changelog links to the work
commit's hash, functional changes are easy to revert without touching
the changelog, and forcing the second step prevents declaring a phase
"done" without documenting what was learned.

### CLAUDE.md as entry point

Every session you open on this project starts with `CLAUDE.md`. So:

- List the **mandatory reading order** (CLAUDE.md → 00-overview.md →
  CHANGELOG.md → current phase doc).
- Keep a "**What NOT to do**" section with project-specific anti-patterns
  (forbidden packages, reverted decisions, dangerous shortcuts). This is
  the best prophylactic against a fresh session reintroducing code the
  team already discarded.
- Keep it current. Every time the stack or conventions change, update it
  in the same commit. A stale `CLAUDE.md` is worse than none — it causes
  silent divergence.

Template in `references/claude-md-template.md`.

### CHANGELOG.md per phase

One entry per closed phase with fixed fields: Done, Plan deviations,
Hot decisions, Stumbles and resolutions, Critical info for later phases,
Verification, Final commit (hash). Template in
`references/changelog-template.md`.

The most important rule: the CHANGELOG is **not** written before closing
the phase. It's written **after** commit 1, exactly when you already
know what landed as expected and what didn't. Writing it a priori
reduces its value.

### Non-blocking open decisions list

Things the plan leaves open because they don't block any phase but need
to be decided before the project closes. They live at the bottom of
`00-overview.md`. While open, they're visible flags; when closed, move
them to "Closed decisions" with a pointer to the rationale. Template in
`references/decisions-log-template.md`.

## Per-phase spawn pattern

When a phase is ready to execute, instead of coding it in the current
session, spawn a fresh session with a **self-contained** brief. The new
session has no access to history; the prompt is its only source of truth.

A spawn brief always has the same sections:

1. (Optional) recommended model
2. Mini project context (3-5 lines)
3. Mandatory reading order inside the repo
4. Phase objective
5. Constraints — "what NOT to do"
6. Concrete deliverable
7. Phase closure convention (two commits literal)
8. Expected stumbles

Full template in `references/phase-spawn-prompt-template.md`.

## When to run a cross-phase audit

When a closed decision is reversed (e.g. "we're switching from a hosted
CMS to local content", "we're moving infra from AWS to GCP", "we're no
longer doing i18n"), the right behavior isn't just to update the current
phase. You have to audit ALL phases written so far to reconcile stale
references, update `CLAUDE.md`, and re-spawn pending session chips if
the change invalidates their briefs.

Full checklist in `references/cross-phase-audit-checklist.md`. Skipping
this step is the most common cause of silent divergence between docs
and code.

## Optional intermediate phase: design handoff

If the project has a design stage prior to UI development, insert an
intermediate phase (typically `phase-02b-design-handoff.md`) that
accepts the designer's bundle (zip with tokens, screenshots, MANIFEST)
and wires it as mandatory input for subsequent UI phases. Without this
explicit sub-phase, components come out inconsistent with the approved
design. Details in `references/design-handoff-integration.md`.

## Check-only pre-commit hook

Set up a pre-commit hook that **verifies** (without writing) four
things before each commit: format check (no auto-fix), lint, typecheck,
build. Letting the hook silently mutate files is one of the worst
anti-patterns you can introduce: it masks real errors and normalizes
invisible edits.

The implementation differs per stack — Node uses husky, Python uses the
`pre-commit` framework, anything else uses a plain `.git/hooks/pre-commit`
script. Pick the matching option from `assets/pre-commit/README.md`,
which contains the picker plus the three ready-to-copy variants
(`node-husky.sh`, `python.yaml`, `plain.sh`).

The check-only philosophy is what matters; the installer is just plumbing.

## Anti-patterns to avoid

- **Mixing two phases in one commit** — breaks the per-phase unit
  principle and makes the CHANGELOG impossible to map to hashes
- **Skipping commit 2 of closure** — without the CHANGELOG entry the
  phase isn't closed; the next Claude won't know what happened
- **Editing past phase docs without a cross-phase audit** — pins stale
  info in places nobody checks; better to note the correction in the
  current phase's CHANGELOG entry
- **Using `--write` in the pre-commit hook** — silent mutation, bites
  later
- **Spawning a session without an explicit reading order** — the
  session guesses and reintroduces reverted decisions
- **Forgetting the open decisions list** — they become decisions taken
  by default in code that can no longer be negotiated

## Pointers — what to read when

This `SKILL.md` is the entry. To go deeper, open the right reference:

- **`references/workflow.md`** — full step-by-step flow. Read it before
  starting Phase 0 with a new user. It's the master document.
- **`references/master-plan-template.md`** — when writing
  `00-overview.md`
- **`references/phase-doc-template.md`** — when writing each
  `phase-NN-*.md`
- **`references/claude-md-template.md`** — when initializing
  `CLAUDE.md`
- **`references/changelog-template.md`** — when adding a CHANGELOG
  entry
- **`references/plans-readme-template.md`** — when creating
  `docs/plans/README.md`
- **`references/phase-spawn-prompt-template.md`** — when spawning a
  per-phase session
- **`references/cross-phase-audit-checklist.md`** — when a closed
  decision is reversed
- **`references/design-handoff-integration.md`** — only if the project
  has a separate design phase
- **`references/decisions-log-template.md`** — when adding or closing
  decisions in the master plan
- **`assets/pre-commit/README.md`** — when initializing the repo, to
  pick the right pre-commit setup (Node / Python / anything else) and
  copy the matching variant
- **`assets/node-package-scripts.json`** — Node-only: for `package.json`
  `scripts` snippets across common Node setups (Turborepo, single
  package, Next.js, pnpm, Bun, library publish). Skip if your stack
  isn't Node — equivalent task definitions live in `pyproject.toml`,
  `Makefile`, `justfile`, etc.

Don't open all references at once. Load progressively the one that fits
what the conversation is about.
