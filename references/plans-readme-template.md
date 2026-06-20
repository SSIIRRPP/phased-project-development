# Template — `docs/plans/README.md`

Navigable index of the project's phases. Works as a table of contents:
scannable, with one link per phase and a clear status.

> **Language**: this template is in English for portability. The actual
> `README.md` you produce can be in whatever language the dev prefers.

Copy this template to `docs/plans/README.md` and substitute the
`{{...}}` placeholders. It gets updated at every phase closure (to move
status pending → closed) and at every intermediate phase insertion.

---

```markdown
# Plans — {{Project name}}

Index of development phases. The master plan lives in
[`00-overview.md`](./00-overview.md). Each phase has its own doc with
typed sections (objective, steps, verification, stumbles, closure with
two commits).

## How to use this directory

1. Read [`../../CLAUDE.md`](../../CLAUDE.md) first for the full reading
   order
2. Read [`00-overview.md`](./00-overview.md) for the master plan
3. Read [`../../CHANGELOG.md`](../../CHANGELOG.md) to know which phases
   are already closed
4. Open the `phase-NN-*.md` for the current phase

## Conventions

- **Naming**: `phase-NN-{kebab-name}.md` with padding (`02`, not `2`)
- **Intermediate phases**: letter suffix (`phase-02b-...`) sorting
  between `02` and `03` without renumbering
- **Closure**: two commits — work + `chore(changelog): close phase N`

## Index

| # | Phase | Status | Doc |
|---|---|---|---|
| 0 | {{Bootstrap repo}} | {{🟢 Closed / 🟡 In progress / ⚪ Pending}} | [phase-00-{{name}}.md](./phase-00-{{name}}.md) |
| 1 | {{Phase 1}} | ⚪ Pending | [phase-01-{{name}}.md](./phase-01-{{name}}.md) |
| 2 | {{Phase 2}} | ⚪ Pending | [phase-02-{{name}}.md](./phase-02-{{name}}.md) |
| 2b | {{Intermediate phase, e.g. Design handoff}} | ⚪ Pending | [phase-02b-{{name}}.md](./phase-02b-{{name}}.md) |
| 3 | {{Phase 3}} | ⚪ Pending | [phase-03-{{name}}.md](./phase-03-{{name}}.md) |
| 4 | {{Phase 4}} | ⚪ Pending | [phase-04-{{name}}.md](./phase-04-{{name}}.md) |
| 5 | {{Phase 5}} | ⚪ Pending | [phase-05-{{name}}.md](./phase-05-{{name}}.md) |
| 6 | {{Phase 6}} | ⚪ Pending | [phase-06-{{name}}.md](./phase-06-{{name}}.md) |
| {{N}} | {{...}} | ⚪ Pending | [phase-{{NN}}-{{name}}.md](./phase-{{NN}}-{{name}}.md) |

Legend:
- 🟢 Closed — both commits are in main
- 🟡 In progress — session spawned, not closed
- ⚪ Pending — not started yet

## If there's a design handoff

If the project has an intermediate phase like
`phase-02b-design-handoff.md`, the design bundle lives in
`docs/design/` and becomes mandatory input for the following UI phases.

## If there are pivots

When a closed decision is reversed (stack change, vendor change, etc.),
run the cross-phase audit **before** continuing. The final audit commit
should land as an entry in the current CHANGELOG phase.

## How to add a new phase

1. Create `phase-NN-{{name}}.md` using the
   `references/phase-doc-template.md` template from the skill
2. Add it to this index with status ⚪
3. Add it to the "Implementation phases" list in
   [`00-overview.md`](./00-overview.md)
4. If it's intermediate, adjust links in the headers of adjacent phases
   ("Previous phase", "Next phase")
```

---

## How to maintain it

This `README.md` gets updated at these moments:

- **Phase closure** → move its row from 🟡/⚪ to 🟢 (administrative
  commit of the closure)
- **Phase spawn** → move from ⚪ to 🟡
- **Intermediate phase insertion** → add row with letter suffix
- **Reordering** → rename `phase-NN-...md` (only if no commits
  reference the old path)

---

## Anti-patterns

- **README without status table** — without the status column the
  reviewer doesn't know where the project stands
- **README with long prose** — this is an index. Prose belongs in
  `00-overview.md`
- **Renumbering phases to "clean up" the letter suffix** — breaks
  CHANGELOG and past commit links. Aesthetics aren't worth it
- **Forgetting to update status on closure** — if the table lies,
  nobody uses it
