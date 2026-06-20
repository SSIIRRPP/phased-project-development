#!/usr/bin/env bash
#
# Uninstall the phased-project-development skill from ~/.claude/skills/
#
# Usage:
#   ./uninstall.sh                # ask before removing
#   ./uninstall.sh --force        # remove without asking
#   ./uninstall.sh -h | --help    # this help

set -euo pipefail

SKILL_NAME="phased-project-development"
TARGET_DIR="${HOME}/.claude/skills/${SKILL_NAME}"

FORCE=false

usage() {
  sed -n '2,9p' "${BASH_SOURCE[0]}" | sed 's/^# \{0,1\}//'
}

log()  { printf "→ %s\n" "$*"; }
warn() { printf "⚠ %s\n" "$*" >&2; }
err()  { printf "✗ %s\n" "$*" >&2; exit 1; }

while [[ $# -gt 0 ]]; do
  case "$1" in
    --force)   FORCE=true; shift ;;
    -h|--help) usage; exit 0 ;;
    *) err "Unknown flag: $1 (use --help)" ;;
  esac
done

if [[ ! -e "${TARGET_DIR}" && ! -L "${TARGET_DIR}" ]]; then
  log "Nothing to uninstall — ${TARGET_DIR} does not exist"
  exit 0
fi

if [[ -L "${TARGET_DIR}" ]]; then
  log "Detected symlink install"
elif [[ -d "${TARGET_DIR}" ]]; then
  log "Detected copy install"
fi

if ! ${FORCE}; then
  warn "About to remove: ${TARGET_DIR}"
  read -r -p "Continue? [y/N] " ans
  [[ "${ans}" =~ ^[yY]$ ]] || err "Aborted"
fi

rm -rf "${TARGET_DIR}"
log "✅ Uninstalled ${SKILL_NAME}"
