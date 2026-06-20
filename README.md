# phased-project-development

A Claude Code skill for structuring non-trivial software projects as a series
of discrete phases with explicit planning, versioned docs, and execution in
independent spawned sessions.

The skill captures a battle-tested methodology: discovery conversation that
concretizes project type → master plan → typed per-phase docs → fresh session
per phase with self-contained brief → two-commit closure (work + changelog) →
cross-phase audits on pivots → optional design handoff as intermediate phase.

It applies to any project where a single session won't fit all the work or
where the risk of divergence between phases is high: websites, end-to-end
products, large migrations, massive refactors, libraries from scratch,
distributed services.

> **Output language**: the skill is written in English for portability, but
> the docs you produce (`CLAUDE.md`, `00-overview.md`, phase docs,
> `CHANGELOG.md`) can be in whatever language matches the dev's conversation.

---

## Installation

### Option A — Install script (recommended)

```bash
git clone https://github.com/<your-username>/phased-project-development.git
cd phased-project-development
./install.sh
```

The script copies the skill files into `~/.claude/skills/phased-project-development/`.
Re-run it any time to upgrade after pulling.

### Option B — Symlink (for development on the skill itself)

```bash
git clone https://github.com/<your-username>/phased-project-development.git ~/repos/phased-project-development
ln -s ~/repos/phased-project-development ~/.claude/skills/phased-project-development
```

Edits to the cloned repo are picked up live by Claude Code on the next
session.

### Option C — Manual copy

```bash
git clone https://github.com/<your-username>/phased-project-development.git
mkdir -p ~/.claude/skills
cp -R phased-project-development ~/.claude/skills/phased-project-development
```

Make sure to exclude the wrapper files (`README.md`, `LICENSE`, `install.sh`,
`uninstall.sh`, `.gitignore`) — only the skill payload (`SKILL.md`,
`references/`, `assets/`, `evals/`) goes inside `~/.claude/skills/<name>/`.
The install script handles this for you.

---

## Verifying the install

After installing, open a Claude Code session anywhere on your machine and ask:

> "Help me structure a new project — it's going to be a [whatever]"

The skill should activate (you'll see it in the available skills) and lead a
Phase 0 discovery conversation.

You can also confirm the files are in place:

```bash
ls ~/.claude/skills/phased-project-development/
# Expect: SKILL.md  assets  evals  references
```

---

## Uninstalling

```bash
./uninstall.sh
```

Or manually:

```bash
rm -rf ~/.claude/skills/phased-project-development
```

If you used Option B (symlink), this only removes the symlink — your cloned
repo stays at `~/repos/phased-project-development`.

---

## Updating

```bash
cd phased-project-development        # wherever you cloned it
git pull
./install.sh                          # if using Option A
# (Option B users don't need to do anything — symlink points at the repo)
```

---

## What's inside the skill

```
phased-project-development/
├── SKILL.md                                       Entry point with frontmatter
├── references/
│   ├── workflow.md                                Full step-by-step workflow
│   ├── master-plan-template.md                    00-overview.md scaffold
│   ├── phase-doc-template.md                      phase-NN-name.md scaffold
│   ├── claude-md-template.md                      CLAUDE.md scaffold
│   ├── changelog-template.md                      CHANGELOG.md scaffold
│   ├── plans-readme-template.md                   docs/plans/README.md scaffold
│   ├── phase-spawn-prompt-template.md             Spawn prompt scaffold
│   ├── cross-phase-audit-checklist.md             Audit checklist for pivots
│   ├── design-handoff-integration.md              Optional intermediate phase
│   └── decisions-log-template.md                  Open decisions log
├── assets/
│   ├── pre-commit/                                Check-only pre-commit, per stack
│   │   ├── README.md                              Picker + philosophy
│   │   ├── node-husky.sh                          Node/TS via husky
│   │   ├── python.yaml                            Python via pre-commit framework
│   │   └── plain.sh                               Anything else (Go, Rust, …)
│   └── node-package-scripts.json                  package.json scripts (Node only)
└── evals/
    └── evals.json                                 Test prompts
```

Read `SKILL.md` for the full method description.

---

## Origin

Extracted from the methodology used to develop the Marquez Gestor landing page
([reference project](https://github.com/<your-username>/adri-landing-page) — if
public). The pattern proved itself across 11 phases including a major pivot
(hosted CMS → local content) and an intercalated design handoff phase from
Claude Design.

---

## License

MIT. See [LICENSE](./LICENSE).
