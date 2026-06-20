#!/usr/bin/env sh
#
# Husky pre-commit hook — check-only (no auto-fix)
#
# This policy is deliberate: the hook DETECTS problems, it does NOT fix
# them silently. Auto-fix hides divergences and normalizes invisible
# edits that slip in without review. If the hook fails, the developer
# fixes and re-commits.
#
# To install:
#   1. Copy this file to .husky/pre-commit in the repo
#   2. chmod +x .husky/pre-commit
#   3. (If using husky v9+) yarn husky or npx husky
#
# Customize the commands to fit the project stack. Variants at the end.

. "$(dirname -- "$0")/_/husky.sh"

set -e

echo "→ Pre-commit checks (no auto-fix)"

# ---------------------------------------------------------------------------
# Variant Node + Yarn 4 (the pattern used in Marquez Gestor)
# ---------------------------------------------------------------------------

# 1. Format check — IMPORTANT: --check, NEVER --write
yarn prettier --check .

# 2. Lint
yarn turbo run lint

# 3. Typecheck
yarn turbo run typecheck

# 4. Build (smoke — if build fails, you can't commit)
yarn turbo run build

echo "✅ Pre-commit checks OK"


# ---------------------------------------------------------------------------
# Variants for other stacks — uncomment the one that applies and comment
# out the variant above
# ---------------------------------------------------------------------------

# Variant Node + npm
# -------------------
# npx prettier --check .
# npm run lint
# npm run typecheck
# npm run build

# Variant Node + pnpm
# --------------------
# pnpm prettier --check .
# pnpm lint
# pnpm typecheck
# pnpm build

# Variant Python + uv + ruff + pytest
# -------------------------------------
# uv run ruff format --check .
# uv run ruff check .
# uv run mypy .
# uv run pytest -q

# Variant Python + poetry + black
# --------------------------------
# poetry run black --check .
# poetry run flake8 .
# poetry run mypy .
# poetry run pytest -q

# Variant Go
# -----------
# gofmt -l . | grep . && { echo "gofmt issues"; exit 1; } || true
# go vet ./...
# go test ./...
# go build ./...

# Variant Rust
# -------------
# cargo fmt --all -- --check
# cargo clippy --all-targets --all-features -- -D warnings
# cargo test --all-features
# cargo build --release

# Variant TypeScript + Bun
# -------------------------
# bun x prettier --check .
# bun run lint
# bun run typecheck
# bun run build
