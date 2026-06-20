# Template — Phase spawn prompt

The prompt handed to a spawned session (chip, sub-agent, new terminal).
It must be **self-contained**: the session has no access to the
conversation history that spawned it. Its only source of truth is this
prompt + the repo files.

**Critical rules**:

- The prompt is plain markdown
- It includes mandatory reading order inside the repo (no assumed
  context)
- It has a "What you should NOT do" section with anti-patterns
- It ends with the two-commit closure convention, literal
- It's relatively short — real detail lives in the `phase-NN-*.md`

> **Language**: this template is in English for portability. The actual
> spawn prompt you write can be in whatever language the dev (and the
> spawned session) will use. Keep the section structure unchanged.

---

## Generic template

```markdown
# {{Short title, e.g. "Execute Phase {{N}} — {{phase name}}"}}

## ⚠️ Before starting

<!-- NOTE: if the phase needs a specific model (e.g. Sonnet 4.6 for
     visual QA, Opus for architecture), say so here explicitly. -->

Confirm you're running on the recommended model: **{{model, e.g.
claude-sonnet-4-6 / claude-opus-4-8 / any}}**. If the banner indicates a
different model and the phase is demanding, stop and let the user know.

## Project context

You're working on **{{project name}}** at `~/repos/{{path}}`.

{{1-3 lines describing the project in natural language. Main stack. Why
it's being built.}}

## Mandatory reading order

Before touching code, read IN THIS ORDER:

1. `CLAUDE.md` — project conventions, "what NOT to do"
2. `docs/plans/00-overview.md` — master plan
3. `CHANGELOG.md` — which phases are already closed and what was
   learned
4. `docs/plans/phase-{{NN}}-{{name}}.md` — **your phase**, with all
   its steps
{{5. (If the phase touches UI) `docs/design/{{...}}` or the relevant
     bundle}}

## Session objective

{{1-3 lines: what this phase delivers. Don't repeat the doc; summarize.}}

## What you should NOT do

<!-- NOTE: phase-specific anti-patterns. Pull the relevant ones from
     CLAUDE.md "What you should NOT do" and restate them here. If this
     phase has extra anti-patterns (e.g. "don't introduce DatoCMS even
     if you see old refs in previous commits"), add them. -->

- ❌ {{Anti-pattern 1}}
- ❌ {{Anti-pattern 2}}
- ❌ {{Anti-pattern 3}}
- ❌ Do NOT commit real secrets — use `.env.example` for placeholders
- ❌ Do NOT mix this phase's work with opportunistic cleanups — if you
     see something to fix, note it in CHANGELOG "Notes for next session"

## Concrete deliverable

<!-- NOTE: observable outcome. The session knows it's done when it can
     check all of these. -->

- [ ] {{Criterion 1, e.g. "Pages X and Y are generated in `dist/`"}}
- [ ] {{Criterion 2, e.g. "`yarn typecheck` passes without errors"}}
- [ ] {{Criterion 3, e.g. "Lighthouse Performance ≥ 95 on {{page}}"}}
- [ ] {{Criterion 4}}
- [ ] Both closure commits are in `main` (see section below)

## Phase closure — two mandatory commits

### Commit 1 — work

```bash
# 1. Tick every "Verification / definition of done" box in
#    docs/plans/phase-{{NN}}-{{name}}.md
# 2. Stage the changes — EXCLUDE CHANGELOG.md
git add {{concrete paths, or whatever applies}}
git status  # confirm CHANGELOG.md is NOT staged
git commit -m "{{feat/fix/chore}}({{scope}}): {{description}} (Phase {{N}})

{{- bullet 1
- bullet 2
- bullet 3}}"
```

### Commit 2 — administrative (CHANGELOG)

```bash
# 3. Edit CHANGELOG.md adding this phase's entry
#    (template in references/changelog-template.md of the skill)
# 4. Include short hash of commit 1 in "Final commit"
git add CHANGELOG.md
git commit -m "chore(changelog): close phase {{N}}"
git log -2 --oneline  # confirm both are present
```

Without **both commits** the phase is NOT closed.

## Possible stumbles

<!-- NOTE: copy expected stumbles from phase-NN-*.md or add ones you
     see as concrete risks. -->

- **{{Stumble 1}}**: {{symptom}}. {{Expected resolution}}.
- **{{Stumble 2}}**: {{symptom}}. {{Expected resolution}}.

## Strict rules for this session

1. **Do NOT fix things outside this phase's scope.** Note them in
   CHANGELOG "Notes for next session".
2. **Do NOT modify already-closed phases.** If you see something wrong,
   note it as "Retrospective insight" in YOUR phase's CHANGELOG entry.
3. **Do NOT skip the two-commit convention.** Even if it feels
   redundant, that's what preserves traceability.
4. **Ask ONLY if you're blocked** — if you have enough information to
   make a decision and document it, do so and note it in "Hot
   decisions" of the CHANGELOG.

## Final verification

Before declaring the phase closed:

```bash
# Commit 1's hash is in CHANGELOG.md
grep "$(git log -2 --format=%h | tail -1)" CHANGELOG.md

# Both commits are in main
git log -2 --oneline

# Build passes
{{build command}}
```

If any of these fail, the phase is NOT closed. Resolve before declaring
the work delivered.
```

---

## Variants by spawn context

### If the phase requires cloud infra access

Add a block before "Objective":

```markdown
## Credentials needed

This phase uses:
- {{Service 1}} — credentials in `{{path or env var}}`
- {{Service 2}} — credentials in `{{...}}`

If any is missing, **stop and notify the user**. Do NOT improvise new
credentials.
```

### If the phase is QA / audit (no app code)

Replace "Phase closure" with a variant without app work commit:

```markdown
## Deliverable

A single document in `docs/qa/{{name}}.md` with the audit.

## Strict rules

- **Do NOT fix anything.** Only document.
- **Do NOT make commits.** The user will do them later.
- **Do NOT modify app code.** Only create the doc + screenshots.
```

### If the phase is exploratory / discovery

Replace "Concrete deliverable" with:

```markdown
## Concrete deliverable

A document `docs/research/{{name}}.md` with:
- What was learned
- Recommended decisions (not yet taken — user decides at the end)
- Remaining open questions
- External references and links consulted
```

---

## Spawn prompt anti-patterns

- **Short prompts without reading order** — the session guesses,
  reintroduces reverted decisions
- **Long prompts with full project context inline** — wasting context;
  the `phase-NN-*.md` already has the detail
- **Forgetting the "What you should NOT do" section** — without it the
  session reintroduces known anti-patterns
- **Forgetting the literal two-commit closure convention** — without it
  some models do a single "clean" commit
- **Mentioning vague deadlines** ("quick", "soon") — without concrete
  metric the session optimizes arbitrarily. If there's a deadline, say
  it as a date. If not, don't mention it.
