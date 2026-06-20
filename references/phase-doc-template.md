# Template — `docs/plans/phase-NN-name.md`

Copy this template to `docs/plans/phase-NN-{kebab-name}.md` and
substitute the `{{...}}` placeholders. The inline `<!-- NOTE: ... -->`
blocks explain when to deviate; delete them when adapting.

**Naming**: `NN` with two-digit padding (`02`, not `2`). For
intercalated phases, letter suffix (`phase-02b-design-handoff.md`). The
name after `NN` is short, descriptive kebab-case.

> **Language**: this template is in English for portability. The
> `phase-NN-*.md` you produce can be in whatever language the dev
> prefers. Keep the section structure unchanged.

---

```markdown
# Phase {{N}} — {{Short descriptive name}}

> Master plan: [`00-overview.md`](./00-overview.md)
> Previous phase: [`phase-{{N-1}}-{{name}}.md`](./phase-{{N-1}}-{{name}}.md)
> Next phase: [`phase-{{N+1}}-{{name}}.md`](./phase-{{N+1}}-{{name}}.md)

<!-- NOTE: if this is the first phase, omit "Previous phase". If it's
     the last, omit "Next phase". For intermediate phases with letter
     suffix, the previous/next links skip the letter (previous is the
     one without the letter). -->

## Objective

<!-- NOTE: 3-5 lines. What this phase delivers, what it doesn't, what
     it unblocks. No implementation details. -->

{{Objective description in natural language.}}

At the end of the phase: {{observable outcome, e.g. "the site is served
statically on localhost:3000 with all pages pre-rendered"}}.

## Prerequisites

<!-- NOTE: checkbox list. What must exist/work BEFORE starting this
     phase. If something is missing, the executing session must stop
     and report. -->

- [ ] {{Prerequisite 1}}, e.g. "Phase {{N-1}} closed (commits in main)"
- [ ] {{Prerequisite 2}}, e.g. "{{External service}} configured and
      credentials in {{Secret Manager / .env / etc.}}"
- [ ] {{Prerequisite 3}}
- [ ] {{...}}

## Closed decisions for this phase

<!-- NOTE: numbered list. Decisions that apply to this phase and will
     NOT be reopened during its execution. If a decision emerges during
     the phase, it goes to "Hot decisions" in CHANGELOG, not here. -->

- **{{Decision 1}}** — {{short reason or pointer to overview section}}
- **{{Decision 2}}** — {{short reason}}
- **{{Decision 3}}** — {{short reason}}

## Detailed steps

<!-- NOTE: numbered. Each step is executable: "Create X with content
     Y", not "There must be an X". Include example code blocks when the
     content is obvious. If a step has several options, pick the
     recommended one and mention alternatives in a sub-paragraph. -->

### 1. {{Step 1 title}}

{{Short description of the what.}}

```{{language}}
{{example code if applicable}}
```

{{Notes or substeps if any.}}

### 2. {{Step 2 title}}

{{...}}

### 3. {{...}}

<!-- NOTE: typically 5-10 steps. More than 12 and the phase is too big;
     consider splitting it. -->

## Files created or modified

<!-- NOTE: two lists. What gets created and what gets modified. Helps
     the reviewer confirm before merging. -->

### Created

- `{{path/file}}` — {{what it does}}
- `{{path/file}}` — {{what it does}}

### Modified

- `{{path/file}}` — {{what changes}}
- `{{path/file}}` — {{what changes}}

<!-- NOTE: if the phase also deletes files, add a third list "Deleted". -->

## Verification / definition of done

<!-- NOTE: checkbox list of checkable criteria. Each checkbox must be
     validatable with a concrete command or visual inspection. Without
     this clear section, the phase is never "done". -->

- [ ] {{Criterion 1}}, e.g. "`yarn build` passes without errors"
- [ ] {{Criterion 2}}, e.g. "Pages X, Y, Z are generated in `dist/`"
- [ ] {{Criterion 3}}, e.g. "Lighthouse Performance ≥ 95 on {{page}}"
- [ ] {{Criterion 4}}, e.g. "E2E test `tests/{{...}}.spec.ts` passes"
- [ ] {{Criterion 5}}
- [ ] {{...}}

## Possible stumbles

<!-- NOTE: anticipate problems you already see as risks. For each:
     how it's detected and how it's resolved. This section gives the
     most value to the session that executes the phase. Don't skip it
     because you think "we'll figure it out". -->

- **{{Stumble 1}}**: {{symptom}}. {{Expected resolution or hint}}.
- **{{Stumble 2}}**: {{symptom}}. {{Resolution}}.
- **{{Stumble 3}}**: {{...}}

## Phase closure — two mandatory commits

Before declaring the phase closed, **two commits must land in this
order**:

### Commit 1 — phase work

1. ✅ Tick every box in "Verification / definition of done".
2. ✅ `git add` the actual phase changes. **Do NOT include
      `CHANGELOG.md`**.
3. ✅ Commit with a descriptive message, e.g.:
   ```
   {{feat / fix / chore}}({{scope}}): {{short description}} (Phase {{N}})

   - {{main change 1}}
   - {{main change 2}}
   - {{main change 3}}
   ```

### Commit 2 — administrative closure (changelog)

4. ✅ **Update [`../../CHANGELOG.md`](../../CHANGELOG.md)** with a new
   entry for this phase. Include at minimum:
   - What was actually done
   - Plan deviations
   - Hot decisions
   - Stumbles and resolutions
   - **Critical info for later phases**: {{list of things the next
     session needs to know, e.g. credentials created, naming
     decisions, observed gotchas}}
   - **Short hash of commit 1** in the entry's "Final commit" field.
5. ✅ `git add CHANGELOG.md` and commit:
   `git commit -m "chore(changelog): close phase {{N}}"`.

Without **both commits** the phase isn't closed.

## Notes for the next session (Phase {{N+1}})

<!-- NOTE: hints, gotchas, or decisions the next session should know
     about before starting. If the next phase requires something THIS
     phase should leave ready, remind it here. -->

- {{Note 1}}
- {{Note 2}}
- {{...}}
```

---

## Variants by phase type

### Bootstrap phase (Phase 0 / 0.5)

- "Closed decisions for this phase" can be short or empty
- "Verification" focuses on "the repo exists and the base scripts
  work"
- No previous phase; the header only links overview and next

### Content / design discovery phase

- Add an "Accepted inputs" section (what bundle is accepted, format,
  location)
- "Detailed steps" becomes an extraction + validation procedure
- "Verification" lists what was understood from the input before
  proceeding

### Migration phase (cutover)

- Add an explicit "Rollback plan" section
- Add a "Data to verify post-cutover" section
- "Possible stumbles" includes downtime, race conditions, idempotency

### Final phase / release

- Add a "Post-release checklist" section (monitoring, alerts, comms)
- "Verification" includes sanity check of the published version
- "Notes for the next session" can be "Project in maintenance" if
  there are no more phases

---

## Anti-patterns

- **Detailed steps that only describe the what but not the how** — if
  the next Claude has to guess, it fails
- **Empty "Possible stumbles"** — there are always stumbles; note at
  least 2-3
- **Vague verification** ("everything works") — without concrete
  criteria, nobody knows when to close
- **Closure with one commit mixing work and CHANGELOG** — breaks the
  convention and loses traceability
- **Forgetting commit 1's hash in the CHANGELOG entry** — the second
  commit loses its audit value
