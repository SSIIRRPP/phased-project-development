# Template — `docs/plans/00-overview.md`

Copy this template to `docs/plans/00-overview.md` and substitute the
`{{...}}` placeholders. The inline `<!-- NOTE: ... -->` blocks explain
when to deviate or remove sections. Delete them once you've adapted the
file.

> **Language**: this template is in English for portability. The actual
> `00-overview.md` you produce can be in whatever language the dev
> prefers — translate placeholders, headings, and prose to match. Keep
> the section structure unchanged.

---

```markdown
# {{Project name}} — Master Plan

## Context

<!-- NOTE: 5-10 lines. What's being built, for whom, why NOW. Include
     product domain, relevant business constraints, and deadline if any.
     This section is read by every spawned session before touching code.
     Without context, technical decisions lose meaning. -->

{{Project description in natural language: what it does, for whom, what
pain it solves, why it's being built now.}}

Domain / URL / commercial name: `{{domain or product}}`

<!-- NOTE: if there's existing infrastructure to integrate with, say so
     here explicitly. E.g.: "Integrates with the X ERP via webhook". -->

## Final stack

<!-- NOTE: summary table. One row per relevant layer. Keep it minimal
     — details go in the phase docs. -->

| Layer | Choice | Why |
|---|---|---|
| Language | {{TypeScript / Python / Go / Rust / ...}} | {{short reason}} |
| Framework | {{Next.js / Django / Echo / Axum / ...}} | {{short reason}} |
| Infra | {{Vercel / AWS / GCP / on-prem / ...}} | {{short reason}} |
| Storage | {{Postgres / MongoDB / S3 / ...}} | {{short reason}} |
| CI/CD | {{GitHub Actions / Cloud Build / ...}} | {{short reason}} |
| Tests | {{vitest / pytest / ...}} | {{short reason}} |
| {{Other relevant rows}} | {{...}} | {{...}} |

## Repo structure

<!-- NOTE: expected tree at project closure. If it's a monorepo, mark
     the workspaces. If there's infra-as-code, include it. -->

```
{{repo-name}}/
├── docs/
│   └── plans/
│       ├── README.md
│       ├── 00-overview.md
│       └── phase-NN-*.md
├── {{src or apps/web or packages, depending on stack}}
├── tests/
├── CLAUDE.md
├── CHANGELOG.md
└── {{relevant configuration files}}
```

## Architecture

<!-- NOTE: ASCII diagram. Enough for any session to understand how the
     pieces fit. If the project is very small (e.g. a library), drop it.
     If it's big, consider a mermaid diagram. -->

```
{{users / client}}
        │
        ▼
  {{entry point}}
        │
        ▼
  {{main service}}
        │
        ├──▶ {{dependency A}}
        └──▶ {{dependency B}}
```

## Closed decisions

<!-- NOTE: a list of decisions that will NOT be reopened during
     development. If one gets reopened, run a cross-phase audit (see
     references/cross-phase-audit-checklist.md). -->

1. **{{Decision 1}}** — {{short reason}}
2. **{{Decision 2}}** — {{short reason}}
3. {{...}}

## Implementation phases

<!-- NOTE: numbered list with short title + one line. Details belong in
     each phase-NN-*.md. Keep this as a scannable index. -->

0. **Bootstrap repo** — scaffold, CLAUDE.md, husky, base scripts
1. **{{Phase 1}}** — {{one-line description}}
2. **{{Phase 2}}** — {{one-line description}}
3. **{{Phase 3}}** — {{one-line description}}
4. {{...}}

## Critical files

<!-- NOTE: what gets created where, organized by workspace/module if it
     applies. Serves as a quick map for future Claude. -->

### {{Workspace 1 / Folder 1}}

- `{{path/file}}` — {{what it does}}
- `{{path/file}}` — {{what it does}}

### {{Workspace 2 / Folder 2}}

- `{{path/file}}` — {{what it does}}

## End-to-end verification

<!-- NOTE: how the whole thing is tested together. Not unit tests
     (those live in each phase). This is the smoke test of the closed
     project. -->

- {{Verification command or flow 1}}
- {{Verification command or flow 2}}
- Performance / accessibility / SEO target (if it applies)
- {{...}}

## Costs and free tier

<!-- NOTE: only if the project uses cloud infra. If it's local or
     self-hosted, delete this whole section. -->

| Service | Free tier | Expected usage | Cost if exceeded |
|---|---|---|---|
| {{Service 1}} | {{limit}} | {{< X%}} | {{cost/month}} |
| {{Service 2}} | {{limit}} | {{< Y%}} | {{cost/month}} |

Expected monthly cost: {{X € / 0 €}}

## Non-blocking open decisions

<!-- NOTE: things that do NOT block any phase but must be decided
     before project closure. When one closes, move it to "Closed
     decisions". Template in references/decisions-log-template.md. -->

1. **{{Concrete question}}** — {{one-line context}}
2. **{{Concrete question}}** — {{one-line context}}
3. {{...}}
```

---

## How to adapt for different project types

### Library / SDK

- Remove "Architecture" (or reduce to 2 lines) and "Costs and free tier"
- Add a "Public API" section after "Final stack" with the list of stable
  exports the plan promises
- Typical phases: API design, Implementation, Tests, Docs, Release

### Migration

- In "Context" describe source and destination explicitly
- Add a "Cutover plan" section with success and rollback criteria
- Typical phases: Source audit, Mapping, Parallel implementation, Data
  migration, Cutover, Cleanup

### Service / API

- In "Architecture" describing upstream/downstream dependencies is
  mandatory
- Add a "Contracts" section if there are external APIs to honor
- Typical phases: Foundation, Core endpoints, Auth, Integration tests,
  Observability, Deploy

### CLI

- In "Final stack" mandatory: distribution (homebrew, npm, cargo, etc.)
- Add a "Commands" section with the list of subcommands the plan
  promises
- Typical phases: Args parser, Core commands, Output formatting, Tests,
  Release

### Web product / landing

- In "Final stack" also list: routing, i18n (if applies), forms,
  hosting
- Consider adding `phase-02b-design-handoff.md` (see
  `design-handoff-integration.md`)
- Typical phases: Foundation, Static pages, Dynamic pages, Forms, SEO,
  Hosting, CI/CD

---

## Anti-patterns

- **Master plan with per-phase details inside it** — details go in each
  `phase-NN-*.md`. The master plan stays scannable.
- **Over-elaborated architecture diagram** — a 10-line ASCII beats a
  pretty PNG nobody updates
- **Empty phase list or generic titles** — "Phase 5: implementation"
  tells the next Claude nothing. Better: "Phase 5: service catalog with
  listing and dynamic detail"
- **Closed decisions that are actually aspirations** — if the decision
  isn't really made, it goes in "Open decisions"
