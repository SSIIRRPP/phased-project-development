#!/usr/bin/env sh
#
# Husky pre-commit hook — Node/TypeScript projects, check-only.
#
# This file is for stacks managed with husky (npm/yarn/pnpm/bun + a
# package.json with scripts). If your project doesn't use Node at all,
# use one of the sibling files:
#   - python.yaml   (Python with the pre-commit framework)
#   - plain.sh      (any stack, no framework)
#
# To install:
#   1. Install husky in your repo:        yarn add -D husky      (or npm/pnpm/bun)
#   2. Initialize:                        yarn husky
#   3. Copy this file to:                 .husky/pre-commit
#   4. chmod +x .husky/pre-commit
#   5. Ensure package.json has:           "prepare": "husky"
#
# The script assumes your package.json defines: lint, typecheck, build,
# and format:check scripts. See ../node-package-scripts.json for example
# scripts per common Node setup (single repo, Turborepo, Next.js, etc.).

. "$(dirname -- "$0")/_/husky.sh"

set -e

echo "→ Pre-commit checks (no auto-fix)"

# Default: Yarn 4 + Turborepo monorepo (the pattern from Marquez Gestor)
# Swap commands below if you use a different package manager / topology.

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
# Variants for other Node setups — uncomment the one that applies and
# comment out the default block above
# ---------------------------------------------------------------------------

# Single-package Yarn (no Turbo)
# -------------------------------
# yarn prettier --check .
# yarn lint
# yarn typecheck
# yarn build

# npm
# ---
# npx prettier --check .
# npm run lint
# npm run typecheck
# npm run build

# pnpm monorepo
# -------------
# pnpm prettier --check .
# pnpm -r lint
# pnpm -r typecheck
# pnpm -r build

# Bun
# ---
# bun x prettier --check .
# bun run lint
# bun run typecheck
# bun run build
