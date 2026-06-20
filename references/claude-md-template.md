# Template — root `CLAUDE.md`

`CLAUDE.md` is the **mandatory entry point** for any Claude session
touching this repo. It's the first thing spawned sessions load (and what
Claude Code reads automatically when opening the directory). It must be:

- **Short** — < 200 lines ideally. If it grows, move details to
  `docs/`.
- **Up to date** — every stack or convention change requires an update.
- **Actionable** — no prose paragraphs; lists, commands, examples.
- **Project-specific** — team conventions, repo anti-patterns, critical
  pinned versions.

> **Language**: this template is in English for portability. The actual
> `CLAUDE.md` you produce can be in whatever language the dev prefers.
> Keep the section structure.

Copy this template to the repo root and substitute the `{{...}}`
placeholders.

---

```markdown
# {{Project name}} — Claude entry point

{{1-2 lines: what this project is, domain.}}

Living project documentation in [`docs/plans/`](./docs/plans/). Start
there to understand the phased structure.

## Current stack

<!-- NOTE: compact table of the current stack. When you change any key
     decision (framework, infra, critical package), update this table
     in the same commit. -->

| Layer | Choice |
|---|---|
| Language | {{TypeScript / Python / Go / Rust / ...}} |
| Framework | {{Next.js / Django / Echo / ...}} |
| Infra | {{Vercel / AWS / GCP / ...}} |
| Storage | {{Postgres / S3 / ...}} |
| CI/CD | {{GitHub Actions / Cloud Build / ...}} |
| Tests | {{vitest / pytest / ...}} |
| {{Other relevant rows}} | {{...}} |

## `docs/plans/` structure

```
docs/plans/
├── README.md                       Navigable index
├── 00-overview.md                  Master plan
├── phase-00-{{name}}.md
├── phase-01-{{name}}.md
├── phase-02-{{name}}.md
├── phase-02b-{{name}}.md           (optional, intermediate phase)
└── phase-NN-{{name}}.md
```

## Mandatory reading order

Before touching code in a new session:

1. **This file** (`CLAUDE.md`) — conventions, stack, what NOT to do
2. **[`docs/plans/00-overview.md`](./docs/plans/00-overview.md)** —
   master plan
3. **[`CHANGELOG.md`](./CHANGELOG.md)** — what's already been done and
   what was learned
4. **The `docs/plans/phase-NN-*.md` for the current phase** — the
   session knows which phase it executes because the spawn prompt
   says so
5. **(If the phase touches UI)** [`docs/design/{{...}}`](./docs/design/)
   or the relevant design bundle

Don't skip this order. A session that starts from code without going
through the plans will diverge.

## Commit conventions

### Messages

Format {{Conventional Commits / custom}}: `type(scope): description`.

Types used in this repo:
- `feat` — new functionality
- `fix` — bug fix
- `refactor` — change without altering external behavior
- `chore` — maintenance, configuration, scripts
- `docs` — docs only
- `style` — formatting, no logic changes
- `test` — add or adjust tests
- `ci` — pipeline / CI

### Phase closure: two commits

Every `docs/plans/phase-NN-*.md` phase closes with two commits:

1. **Commit 1 — work**: actual changes. **Excludes `CHANGELOG.md`**.
   Descriptive work message.
2. **Commit 2 — administrative**: `CHANGELOG.md` only. Fixed message:
   `chore(changelog): close phase N`.

This convention is not optional. Without both commits the phase isn't
closed.

## What you SHOULD do

- Read the mandatory order before touching code
- Honor the two-commit convention at every phase closure
- Update this `CLAUDE.md` when you change stack or conventions
- Note hot decisions in the `CHANGELOG.md` entry
- Use the defined npm/yarn scripts (`{{npm/yarn}} {{lint, typecheck,
  build, format:check}}`) — the pre-commit hook runs them
- Write in {{project language, e.g. English / Spanish}} for docs,
  commits, and CHANGELOG

## What you should NOT do

<!-- NOTE: this section is what gives most value to CLAUDE.md. Note
     project-specific anti-patterns: forbidden packages (reverted
     decisions), dangerous shortcuts, product decisions already
     discarded. The more concrete, the better. -->

- ❌ {{Example: use package X — discarded because Y}}
- ❌ {{Example: implement Z without going through API W}}
- ❌ {{Example: introduce `any` in TypeScript — explicit fail}}
- ❌ {{Example: pre-commit hooks with `--write` — silent, forbidden}}
- ❌ {{Example: feature flags left live — flags get removed before
       phase closes}}
- ❌ {{Example: comment out code instead of deleting it — git history
       keeps deletions}}
- ❌ {{...}}

## Local setup

<!-- NOTE: exact commands. The session copies and pastes them. -->

### Requirements

- {{Language}} {{version}} ({{recommended manager, e.g. nvm / mise / asdf}})
- {{Package manager}} {{version}} ({{e.g. yarn 4.x via corepack}})
- {{Others, e.g. Docker, gcloud, etc.}}

### Bootstrap

```bash
# Clone
git clone {{url}}
cd {{repo-name}}

# Install
{{install command}}

# Start dev
{{dev command}}
```

### Environment variables

`.env.example` lists the required variables. Copy to `.env` and fill
in.

## How to start the next phase

1. Confirm which phase is next: `git log` shows the last closed;
   `CHANGELOG.md` has the detail
2. Open `docs/plans/phase-NN-{{name}}.md` for the next phase
3. Spawn a new session with the suggested prompt (see
   `docs/plans/phase-NN-{{name}}.md` "Phase closure" section for the
   expected format)
4. The new session closes with two commits and returns here

## Contact / references

<!-- NOTE: optional. If there are people with authority over the
     project, relevant dashboards, external runbooks, etc. -->

- {{Person / role}} — {{context, e.g. "product owner, prioritizes
   phases"}}
- {{Dashboard / runbook}} — {{URL and purpose}}
```

---

## How to maintain it

`CLAUDE.md` is updated at these moments:

- **Any stack change** (framework, runtime, package manager, cloud
  service) → "Current stack" table in the same commit as the change
- **Any reverted decision** → entry in "What you should NOT do" with
  brief context
- **New team convention** (e.g. commit style, PR format) → "Commit
  conventions" section
- **Any cross-phase audit** → review the three critical sections (Stack,
  NOT to do, Reading order)

A stale `CLAUDE.md` is worse than none because it generates silent
divergence. If you're unsure whether to update it, update it.

---

## Anti-patterns

- **`CLAUDE.md` with long explanatory prose** — that prose belongs in
  `docs/plans/00-overview.md`. `CLAUDE.md` is quick reference.
- **`CLAUDE.md` without "What you should NOT do"** — this section is
  where it delivers most value; without it the fresh session trips on
  known anti-patterns
- **`CLAUDE.md` with stale commands** — commands that no longer work
  erode trust in the whole doc. If you test a command and it fails, fix
  it or remove it.
