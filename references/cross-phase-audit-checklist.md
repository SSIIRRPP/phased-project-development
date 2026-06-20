# Checklist — Cross-phase audit after a pivot

When a **closed decision** in `00-overview.md` is reversed mid-project
(stack change, vendor change, product feature reversal), the right move
is NOT to only update the current phase. You have to audit every phase
written so far to reconcile stale references and prevent silent
divergence between docs and code.

Skipping this audit is the most common cause of phases contradicting
each other.

> **Language**: this checklist is in English for portability. Apply it
> to whichever language your project docs are written in.

---

## When to apply this audit

Apply the audit when:

- Stack change (framework, runtime, critical package)
- Cloud/SaaS vendor change (e.g. DatoCMS → local content, AWS → GCP)
- Reverted product decision (e.g. "we're not doing multi-language
  anymore")
- Data model change affecting several phases
- Removal of any planned phase
- Insertion of an intermediate phase affecting later ones

For cosmetic or minor changes (e.g. renaming an env var, adjusting an
error message), just note it in the current phase's CHANGELOG.

---

## Complete checklist

### 1. Re-read `docs/plans/00-overview.md`

- [ ] Confirm **Final stack** reflects the new decision
- [ ] Confirm **Architecture** doesn't mention the reverted component
- [ ] Confirm the **Closed decisions** section notes the reversal with
      a couple of lines on why
- [ ] Confirm the **Implementation phases** list is coherent (some
      planned phase may have lost meaning)
- [ ] If applicable, move the old "Closed decisions" entry to a
      "Reverted decisions" section (don't delete — the history matters)

### 2. Re-read each `phase-NN-*.md` mentioning the reverted element

- [ ] Find affected phases: `grep -ri "{{reverted term}}" docs/plans/`
- [ ] For each affected phase:
  - [ ] Update detailed steps that reference the reverted component
  - [ ] Update the "Files created or modified" list if files change
  - [ ] Update the "Closed decisions for this phase" list
  - [ ] Review whether "Possible stumbles" are still valid
  - [ ] Update "Verification / definition of done" if the criteria
        change

### 3. Update `CLAUDE.md`

- [ ] **Current stack** table reflects the new decision
- [ ] **What you should NOT do** mentions the reverted element as
      forbidden (this is key — without this line, the next session
      reintroduces it because "it used to be there")
- [ ] **Mandatory reading order** is still correct

### 4. Audit already-spawned but not-yet-executed session chips / prompts

If you have chips spawned for future phases (typical pattern: when a
phase finishes, you spawn the next), verify each one:

- [ ] List all pending chips
- [ ] For each chip, review whether the prompt mentions the reverted
      element
- [ ] If it does:
  - [ ] Decide whether to dismiss the chip and re-spawn with an
        updated prompt
  - [ ] Or update the prompt in place if the chip allows it
- [ ] Document in `CHANGELOG.md` which chips got re-spawned

### 5. Reconcile `docs/plans/README.md`

- [ ] If the audit removes any phase, update the index
- [ ] If the audit inserts an intermediate phase (with letter suffix),
      add it to the index

### 6. Reconcile `CHANGELOG.md`

- [ ] **Do not rewrite past entries.** Old entries are history; keep
      them as they are.
- [ ] Add an explicit note in the **current** phase's entry like:
      "Retrospective insight / Pivot: we switched from X to Y because
      Z. This retroactively affects Phases A, B, C. Docs reconciled in
      this commit."

### 7. Decide how to commit the audit

Two options, depending on scope:

**Option A — Single reconciliation commit**:
- When the pivot is manageable (few phases affected, no massive
  renames)
- Message: `docs(plans): reconcile cross-document references after {{X
  → Y}} pivot`
- Pros: single place to review the change. Cons: hard to bisect if it
  breaks something

**Option B — One commit per doc**:
- When the pivot is massive (5+ affected docs)
- One commit per main file: `docs(plans/00-overview): {{...}}`,
  `docs(plans/phase-04): {{...}}`, etc.
- Pros: high granularity. Cons: noisy log

### 8. Verify nothing was left dangling

```bash
# Search remaining references to the reverted term
grep -ri "{{reverted term}}" docs/plans/ CLAUDE.md README.md

# If any appear, decide case by case whether:
# - It's historical (mentioned as "we used to do X") and stays
# - It's active (must be fixed)
```

### 9. Note the pivot in the current CHANGELOG entry

At minimum:
- What was reverted
- Why
- Which phases were reconciled
- Which chips got re-spawned
- Hash of the audit commit

---

## Concrete example — DatoCMS → local content

Real, taken from the Marquez Gestor project. Useful as reference for
what a well-done audit looks like.

**Pivot**: mid-project, the client confirms they won't edit content in
a hosted CMS. We switched from DatoCMS to TS+Markdown locals.

**Audit applied**:

1. `00-overview.md`: stack table drops "CMS" and adds "Content: typed
   local files". Architecture diagram no longer shows DatoCMS bubble.
   "Closed decisions" section notes the change.
2. `phase-03-datocms.md` → renamed to `phase-03-content.md`, fully
   rewritten (DatoCMS schemas → TS types + local service templates).
3. `phase-04-static-pages.md`: snippets that said
   `datocms.request(ABOUT_PAGE_QUERY)` → direct `import { ABOUT }`.
4. `phase-05-services.md`: queries removed, `vite.config.ts` uses
   synchronous `getAllServiceSlugs()` instead of `await` GraphQL.
5. `phase-08-cicd.md`: pipeline drops `DATOCMS_API_TOKEN` and removes
   the second trigger (editorial webhook). Title changes to "single
   trigger".
6. `phase-09-seo-polish.md`: `buildSitemap.ts` uses synchronous
   `getAllServiceSlugs`.
7. `CLAUDE.md`: "What you should NOT do" adds `@sanity/client`,
   `graphql-request`, `@datocms/cli`, `VITE_DATOCMS_API_TOKEN`.
8. Chips for Phases 4, 5, 7, 8, 9, 10 → identified as stale (Phase 6
   was kept because it was content-agnostic).
9. `CHANGELOG.md`: current phase entry notes the pivot with all the
   points above.
10. Single commit: `docs(plans): pivot from DatoCMS to local content
    (TS + Markdown)`.

Result: subsequent phases launched without tripping on orphan DatoCMS
references, and CLAUDE.md prevented reintroducing forbidden packages.

---

## Anti-patterns

- **Skipping the audit because "it's already clear what changes"** —
  there's always a forgotten reference in some distant doc
- **Rewriting historical CHANGELOG** — erasing the past loses
  traceability; better to note the correction in the current entry
- **Forgetting to update CLAUDE.md "What you should NOT do"** —
  without this line, the next session puts the forbidden package back
- **Only auditing the current phase doc** — the problem is that
  **future** phases mention the element; that's where the spawned
  session will trip
- **Audit commit without a final grep** — there's always some leftover
  reference; the final `grep -ri` is 30 seconds of prevention
