# Full workflow — phased-project-development

Primary reference document. Covers the complete cycle from the initial
conversation with the user to closing the project, step by step.

> **Note on language**: this document is in English so the methodology
> ships portable. The artifacts you help the dev produce (CLAUDE.md,
> 00-overview.md, phase docs, CHANGELOG.md, spawn prompts) can be in
> whatever language the dev is using. Match their language. The
> structure stays the same.

Contents:

1. [Phase 0 — Discovery conversation](#phase-0)
2. [Phase 1 — Master plan (`00-overview.md`)](#phase-1)
3. [Phase 2 — Phase decomposition](#phase-2)
4. [Repo initialization](#initialization)
5. [Per-phase execution pattern (spawn)](#execution)
6. [Phase closure with two commits](#closure)
7. [Cross-phase audit when pivots happen](#audit)
8. [When to insert an intermediate phase](#intermediate)
9. [Maintaining the open decisions list](#decisions)
10. [Project closure](#project-closure)

---

<a id="phase-0"></a>
## 1. Phase 0 — Discovery conversation

**Goal**: leave the conversation with a concrete portrait of the project
that lets you decide stack, infra, scope, and phase order.

**How to run it**:

Don't drop a 30-question questionnaire on the user. Run the conversation
in short blocks, presenting options when it helps to decide. Use
`AskUserQuestion` mostly to settle quick binary or ternary decisions.

**Blocks to cover** (adjust order to what the user has already
answered):

### Block 1 — Project type

Before anything else, concretize what kind of project this is. The most
common options:

- Web product / landing / corporate portal
- Web application with auth and backend
- Library / SDK / reusable package
- CLI / command-line tool
- Service / microservice / API
- Migration (vendor, stack, monolith to services)
- Massive refactor of an existing system
- Mobile app (native / cross-platform)
- Data pipeline / ETL
- Distributed system (multiple services, messaging, complex infra)

The phased methodology applies to ALL of these, but the shape of each
phase changes. A website needs Foundation, Pages, Forms, SEO, Hosting
phases. A migration needs Audit, Containerization, Cutover, Verify,
Rollback plan phases. A library needs API design, Implementation, Tests,
Docs, Release.

### Block 2 — Business context

- Why is this being built now? (deadline, opportunity, pain it solves)
- Who are the users? (end customer, internal team, both)
- Are there compliance constraints? (GDPR, HIPAA, PCI, mandatory a11y)
- Who pays for infra? Are there budget constraints?

### Block 3 — Preferred stack and architecture

- Is there pre-existing stack to respect?
- Are there decisions already made that should be formalized as closed
  in `00-overview.md`?
- Is there existing infrastructure to integrate with?

### Block 4 — Design

- Is there prior design? (Figma, Claude Design bundle, other)
- Who approves it?
- Will there be design iterations during development?

If there's prior design → consider an intermediate phase like
`phase-02b-design-handoff.md` (see
`references/design-handoff-integration.md`).

### Block 5 — Operational constraints

- Which machine/environment does development run on?
- Is there existing CI/CD or do we set up new?
- Are there team conventions to respect? (commit message format, lint
  rules, PR style)

### Block 6 — Still-open decisions

Ask directly: "Which things aren't decided yet but won't block kicking
off?" — those go to the non-blocking open decisions list.

### Output of Phase 0

Summarize the full picture to the user in 10-15 lines. **Do NOT advance
to Phase 1 without the user approving that summary.** If the summary is
wrong, go back and probe the blocks you missed.

---

<a id="phase-1"></a>
## 2. Phase 1 — Master plan (`00-overview.md`)

Once the Phase 0 summary is approved, write the master plan using
`references/master-plan-template.md`.

**Mandatory sections**:

1. Context — why we're building this
2. Final stack — summary table
3. Repo structure — expected tree
4. Architecture — ASCII diagram (enough; mermaid if the client will
   render it)
5. Closed decisions — numbered list
6. Implementation phases — numbered list with title + one-line
   description
7. Critical files — what gets created where
8. End-to-end verification — how the whole thing is tested
9. Costs and free tier — only if it applies (cloud infra)
10. Non-blocking open decisions

**Rules of thumb**:

- The master plan must be **complete** before writing any
  `phase-NN-*.md`. Don't start on phases without knowing how many you
  have and in what order.
- If the project is very open and you don't yet know the phase count,
  **say so** explicitly: "Initial plan with N phases; we'll review when
  we close phase K whether more emerge."
- Keep the master plan short and scannable. Details belong in the
  phase docs.

---

<a id="phase-2"></a>
## 3. Phase 2 — Phase decomposition

Each implementation phase gets its own `phase-NN-name.md` following
`references/phase-doc-template.md`.

**Criteria for splitting into phases**:

- **Size**: each phase should fit in one Claude session (ideally net
  diff < ~500 lines; acceptable up to ~1000)
- **Independence**: dependencies between phases should be on
  **artifacts**, not on mental context. Session N should only need the
  committed outputs of prior phases, not have been present when they
  were discussed
- **Verifiability**: each phase must have a checkable "definition of
  done" (checkbox list)

**Typed structure of each phase doc**:

1. Header with links to previous + next phase + `00-overview.md`
2. Objective (3-5 lines)
3. Prerequisites
4. Closed decisions for this phase
5. Detailed steps (numbered, with example code blocks)
6. Files created or modified
7. Verification / definition of done (checkbox list)
8. Possible stumbles (with expected resolutions)
9. Phase closure — two mandatory commits
10. Notes for the next session

**Rules**:

- Each phase doc is written for the Claude that will execute it. Assume
  it arrives at the repo cold, with no prior context. That's why the
  header includes links to previous, next, and overview.
- Detailed steps are **executable**, not descriptive. "Create file X
  with content Y" > "An X file is needed that contains Y".
- The "Possible stumbles" section is not optional. Write down what you
  already see as risk and the expected resolution. This section gives
  the most value to the spawned session.

---

<a id="initialization"></a>
## 4. Repo initialization

Before spawning the first executable phase, the repo needs:

- `CLAUDE.md` at the root, template in
  `references/claude-md-template.md`
- `CHANGELOG.md` at the root with the initial header
- `docs/plans/README.md` with the navigable index
- `docs/plans/00-overview.md`
- `docs/plans/phase-NN-*.md` for each planned phase
- A **check-only pre-commit hook** — pick the variant matching the
  project's stack from `assets/pre-commit/README.md`:
  - Node/TypeScript → husky (`assets/pre-commit/node-husky.sh` →
    `.husky/pre-commit`)
  - Python → pre-commit framework (`assets/pre-commit/python.yaml` →
    `.pre-commit-config.yaml`, then `pre-commit install`)
  - Anything else (Go, Rust, Ruby, Elixir, mixed-stack) →
    `assets/pre-commit/plain.sh` → `.git/hooks/pre-commit`
- For Node projects only: `package.json` with the minimum scripts the
  husky hook expects (lint, typecheck, build, format:check). Snippets
  per Node setup in `assets/node-package-scripts.json`. For non-Node
  stacks, equivalent task definitions live in `pyproject.toml`,
  `Makefile`, `justfile`, etc.

These steps come **before** Phase 3 (the first executable one). Treat
them as part of "Phase 2.5 — Bootstrap repo" if you want to formalize
them. The bootstrap usually fits in a quick session.

---

<a id="execution"></a>
## 5. Per-phase execution pattern (spawn)

When a phase is ready to execute, **don't run it in the current
session** if you can spawn a new one. The reason: the current session
accumulates context from discussions, decisions, exploration. A fresh
session with a self-contained brief reduces noise and forces the brief
to be sufficient (future-proofing).

**How to spawn**:

1. Make sure the `phase-NN-*.md` and `CLAUDE.md` are up to date
2. Make sure the `CHANGELOG.md` has the previous phase closed
3. Write the prompt using
   `references/phase-spawn-prompt-template.md`
4. Spawn it with the available tooling (session chip, sub-agent, new
   terminal — depending on the environment)
5. Wait for the session to close with its two commits
6. Confirm the commits appear in `git log` and the CHANGELOG is
   updated

**Important — strict ordering**: never spawn N+1 before N has closed
with its two commits. Phases depend on artifacts, and artifacts live in
git only when committed.

---

<a id="closure"></a>
## 6. Phase closure with two commits

**Commit 1 — work**:

- `git add` the actual phase changes
- **Exclude `CHANGELOG.md`**
- Descriptive message of the work, e.g.:
  ```
  feat(services): add service listing and detail pages (Phase 5)

  - 12 services from local content layer
  - Featured cards on listing
  - FAQs accordion with keyboard support
  - Related services carousel
  ```

**Commit 2 — administrative closure**:

- Edit `CHANGELOG.md` with the closing entry (using
  `references/changelog-template.md`)
- `git add CHANGELOG.md` only
- Fixed message: `chore(changelog): close phase N`

**Verification**:

```bash
git log -2 --oneline
# Should show:
# <hash2> chore(changelog): close phase N
# <hash1> feat(scope): work commit (Phase N)
```

If only one of the two appears, the phase isn't closed.

---

<a id="audit"></a>
## 7. Cross-phase audit when pivots happen

When a closed decision is reversed (stack change, vendor change, product
decision that invalidates features), run the full audit before
continuing with the next phase.

Checklist in `references/cross-phase-audit-checklist.md`. Summary:

1. Re-read `00-overview.md` and reconcile — stack, architecture,
   decisions, affected phases
2. Re-read each `phase-NN-*.md` that mentions the reverted element
3. Update `CLAUDE.md` — current stack, "what NOT to do" with the now
   forbidden element
4. Re-read the chips/prompts of sessions already spawned but not yet
   executed — re-spawn the ones that are stale
5. Decide whether the audit ships as one reconciliation commit or one
   per doc — depends on scope
6. Note the pivot in the current phase's CHANGELOG entry

Skipping this step is the most common cause of silent divergence.

---

<a id="intermediate"></a>
## 8. When to insert an intermediate phase

An intermediate phase is named with a letter suffix (`phase-02b-...`) so
lexicographic sort places it correctly without renumbering the
followers.

Common cases:

- **Design handoff** (`phase-02b-design-handoff.md`) — when there's a
  design bundle prior to the UI phases. See
  `references/design-handoff-integration.md`.
- **Infra bootstrap** — if cloud / containers / SaaS setup is large
  enough to deserve its own session
- **Data migration** — if a feature phase requires schema moves
- **Legal validation** — if there's a legal/compliance review between
  phases

Inserting an intermediate phase requires:

- Creating the doc with the letter suffix
- Updating the order in `00-overview.md` and in
  `docs/plans/README.md`
- Linking from/to the intermediate phase in the adjacent phases'
  headers
- If the following phases were already spawned, consider them for
  re-spawn

---

<a id="decisions"></a>
## 9. Maintaining the open decisions list

The list lives at the bottom of `00-overview.md`. Each entry is a
concrete question + options + blocker. Template in
`references/decisions-log-template.md`.

**When to add**:

- In Phase 0 if the user says "we'll decide that later"
- During any phase if a question emerges that doesn't block this phase
  but will need a decision before the project closes

**When to close**:

- When it's decided, **before** the phase that consumes it
- When it's decided in a maintenance conversation

**How to close**:

- Move the entry to the "Closed decisions" section with the chosen
  option and a couple of lines on why
- If the decision affects several phases, note it in the current
  phase's CHANGELOG entry

---

<a id="project-closure"></a>
## 10. Project closure

When all phases of the master plan are closed:

1. Verify that `CHANGELOG.md` has an entry per phase
2. Verify that the open decisions list is empty or contains only items
   **consciously** parked for v2
3. Add a final entry to `CHANGELOG.md` like "Final phase — project
   closed" with the project state, observed performance, remaining debt
4. Update `CLAUDE.md` to "Project in maintenance" if it will keep
   living
5. Consider archiving `docs/plans/` with a final README if the repo
   will grow and the plans won't be touched anymore

A closed project leaves a complete log of how it was built, which is
gold for the next Claude that approaches the repo six months later.
