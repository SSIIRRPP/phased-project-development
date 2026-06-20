# Check-only pre-commit hooks

The skill recommends a **check-only** pre-commit hook for every project:
format check, lint, type check, build — all in detection mode, never in
auto-fix mode. Auto-fix hides divergence and normalizes silent edits that
slip past review. Detection forces the developer to see and resolve the
issue.

The **philosophy** is language-neutral. The **implementation** is not —
each ecosystem has its own pre-commit framework. Pick the one matching
your stack and copy the relevant file from this directory.

## Pick your approach

| Project stack | File to use | Framework / mechanism |
|---|---|---|
| Node / TypeScript | [`node-husky.sh`](./node-husky.sh) | [husky](https://typicode.github.io/husky/) (npm package) |
| Python | [`python.yaml`](./python.yaml) | [pre-commit framework](https://pre-commit.com/) |
| Anything else (Go, Rust, Ruby, Elixir, mixed-stack, no Node toolchain available) | [`plain.sh`](./plain.sh) | Plain `.git/hooks/pre-commit` — no framework dependency |

If you want a single tool that works across languages with the same
config format, also consider [lefthook](https://lefthook.dev/) (Go
binary, language-agnostic) — not bundled here but the
[`plain.sh`](./plain.sh) script is a fine substitute for most cases.

## What the hook should always check

Regardless of stack, a check-only pre-commit ideally runs:

1. **Format check** — no auto-write. If formatting is wrong, fail fast.
2. **Lint** — static analysis, idiomatic-code checks.
3. **Type check** — only if the language is typed (TypeScript, Python
   with mypy, Rust, Go, etc.).
4. **Build** — smoke test that the codebase actually compiles before a
   commit lands. Skip this only if your build is genuinely slow (> 30s)
   and you have a CI safety net.

If any of these fails the hook aborts, the commit doesn't happen, and the
developer fixes manually. This is intentional — silent auto-fix is the
anti-pattern this whole approach is designed to prevent.

## Verification after installing

```bash
# 1. The hook file exists and is executable (for sh-based hooks)
ls -la .git/hooks/pre-commit       # or .husky/pre-commit for husky

# 2. Force a check by attempting an empty commit
git commit --allow-empty -m "test: pre-commit hook fires"
# Expect: hook runs and prints its checks
```

If the hook doesn't fire, double-check:

- For husky: `.husky/` directory exists and `prepare: husky` ran during
  `npm install` / `yarn install`
- For pre-commit framework: `pre-commit install` was run after the
  `.pre-commit-config.yaml` was added
- For plain: the file is at `.git/hooks/pre-commit` (NOT
  `.githooks/pre-commit`) and is `chmod +x`

## Why not auto-fix?

Auto-fix (e.g. `prettier --write`, `eslint --fix`, `ruff format`) inside
a pre-commit hook silently mutates files that the developer just staged.
The result is:

- Diffs that don't match what the dev intended to commit
- Cosmetic noise mixed with real changes
- A culture of "the hook will fix it" which masks real style debate
- Hidden bugs from rewriters that over-step (rare but it happens)

If you want auto-fix during development, run the formatter on save in
your editor or as a separate script. The pre-commit hook should be a
gate, not a janitor.
