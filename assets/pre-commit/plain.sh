#!/usr/bin/env sh
#
# Plain pre-commit hook — works for any stack, no framework.
#
# Use this when your project doesn't have (or doesn't want) a hook
# framework like husky or pre-commit. Go, Rust, Ruby, Elixir, mixed
# stacks, or projects that want to avoid an extra dependency.
#
# To install:
#   1. Copy this file to: .git/hooks/pre-commit  (note: .git/hooks/, NOT .githooks/)
#   2. chmod +x .git/hooks/pre-commit
#   3. Customize the commands in the section matching your stack
#
# Caveat: .git/hooks/ is local to each clone and NOT versioned. If you
# want the hook shared across the team, either:
#   - Use a framework (husky for Node, pre-commit for Python, lefthook
#     for anything)
#   - OR set `core.hooksPath` to a versioned directory:
#       git config --local core.hooksPath .githooks
#     and put this file in `.githooks/pre-commit` instead

set -e

echo "→ Pre-commit checks (no auto-fix)"

# ---------------------------------------------------------------------------
# Uncomment the block matching your stack
# ---------------------------------------------------------------------------

# Go
# --
# gofmt -l . | grep . && { echo "✗ gofmt issues — run 'gofmt -w .'"; exit 1; } || true
# go vet ./...
# go test ./...
# go build ./...

# Rust (cargo)
# ------------
# cargo fmt --all -- --check
# cargo clippy --all-targets --all-features -- -D warnings
# cargo test --all-features
# cargo build --release

# Ruby (bundler + rubocop)
# ------------------------
# bundle exec rubocop --no-fix-layout
# bundle exec rspec --fail-fast

# Elixir (mix)
# ------------
# mix format --check-formatted
# mix credo --strict
# mix dialyzer --halt-exit-status
# mix test

# Python without pre-commit framework (rare; usually use python.yaml)
# ------------------------------------------------------------------
# ruff format --check .
# ruff check .
# mypy .
# pytest -q

# Generic / minimal — just verify the build
# -----------------------------------------
# make check       # if you have a Makefile target
# make build

# Multi-stack monorepo — call each language's check sequentially
# --------------------------------------------------------------
# (cd services/api-go && go vet ./... && go build ./...)
# (cd services/web-node && yarn lint && yarn typecheck && yarn build)
# (cd jobs/etl-python && ruff check . && mypy .)

echo "✅ Pre-commit checks OK"
