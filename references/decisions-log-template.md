# Template — Open decisions list

The non-blocking open decisions list lives at the end of
`docs/plans/00-overview.md`. It's the inventory of things that **don't
block any phase** but must be decided before the project closes.

This list is the main mechanism to prevent two common failures:

1. **Decisions taken by default** without anyone deciding consciously —
   they implicitly land in code and become hard to reverse
2. **Decisions that get forgotten** between phases and emerge as
   surprises at the end

> **Language**: this template is in English for portability. The actual
> list you produce in `00-overview.md` can be in whatever language the
> dev prefers.

---

## Structure in `00-overview.md`

At the end of the master plan, add:

```markdown
## Non-blocking open decisions

<!-- Each entry: concrete question + context + when it closes. When
     decided, move to "Closed decisions" with the rationale. -->

1. **{{Concrete question}}** — {{1-2 lines of context}}. *Closes at
   {{milestone}}.*
2. **{{Question}}** — {{context}}. *Closes at {{milestone}}.*
3. **{{Question}}** — {{context}}. *Closes at {{milestone}}.*
```

---

## Format of each entry

A well-written entry has **four components**:

1. **Concrete question**: not abstract. "Sender identity for contact
   emails" > "Email setup"
2. **Context**: 1-2 lines with what we know so far. If there are
   options already on the table, list them
3. **Block (when it closes)**: the earliest milestone where this
   decision must be closed. Usually "before Phase X" or "before
   project close"
4. **Owner** (optional): if a specific person must decide, their
   role/email

---

## Concrete example

```markdown
## Non-blocking open decisions

1. **Sender identity for contact emails** — Do we use
   `noreply@marquezgestor.com` or `contacto@marquezgestor.com`? The
   first is standard; the second allows inline replies but requires
   someone to check the inbox. *Closes before Phase 6 (Forms +
   email)*. Owner: client.

2. **Destination mailbox for claims** — Whether the client prefers
   claims to go to a separate mailbox or all to `contacto@`. Affects
   Cloud Function config. *Closes before Phase 6*. Owner: client.

3. **Languages** — ES only or also EN? Affects routing and content
   volume to produce. *Closes before Phase 2*. Owner: client.
   *Closed on 2026-04-10: ES default + optional EN. Reason: client
   has English-speaking customers in Marbella. Move to "Closed
   decisions" with this note.*

4. **Blog** — v1 or v2? The plan assumes v2. *Closes before project
   close*. Owner: client.

5. **Client access (external link)** — Does it apply? The client
   mentions some customers access an intranet from their previous
   broker; not clear if they want to replicate. *Closes before Phase
   4 (UI pages)*. Owner: client.
```

---

## When to add an entry

- During **Phase 0** (discovery) if the user says "we'll decide that
  later"
- During any phase if a non-urgent question emerges that's needed at
  the end
- When closing a phase, if something undecided remained that **didn't
  affect** this phase but affects a later one

## When to close an entry

- The moment the owner makes the decision
- As late as possible: **before the phase that consumes it**. Forcing
  the close too early produces low-quality decisions
- Ideally, close several decisions at once in a dedicated conversation
  (not embedded in a technical phase)

## How to close an entry

Two options:

### Option A — Move to "Closed decisions"

Cut the entry, paste it in "Closed decisions" of the master plan, and
add:

```markdown
4. **Languages** — ES default + optional EN.
   - *Closed*: 2026-04-10
   - *Reason*: client has English-speaking customers in Marbella
   - *Discarded*: only ES (too limiting), or three languages
     (complexity)
```

### Option B — In-place annotation with *Closed* note

If the decision is marginal and doesn't deserve moving, leave it with
a note:

```markdown
3. **Languages** — ES only or also EN?
   *Closed on 2026-04-10: ES + EN. Reason: English-speaking customers.*
```

For important decisions prefer Option A (easier to find later).

---

## Anti-patterns

- **Open decisions that are actually tasks** — "Implement the form"
  isn't a decision, it's work. It belongs in the corresponding phase's
  doc, not here
- **Open decisions without owner or block** — they stay open forever.
  If you don't know who decides or when, the problem is elsewhere
- **Decisions that close silently in code** — if you make a decision
  without updating this log, the next session doesn't know it's
  decided and reopens the discussion
- **Very long lists** — if you see more than 10 open decisions, there
  are planning problems. Some are mis-categorized tasks, or you're
  deferring decisions that should be made now
- **Vague question** ("Decide design theme") — the format requires a
  concrete question. Reword it
