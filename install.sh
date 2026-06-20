#!/usr/bin/env bash
#
# Install the phased-project-development skill into ~/.claude/skills/
#
# Usage:
#   ./install.sh                 # default install (copy mode)
#   ./install.sh --symlink       # symlink mode (for hacking on the skill)
#   ./install.sh --force         # overwrite without prompt
#   ./install.sh --dry-run       # show what would happen, do nothing
#   ./install.sh -h | --help     # this help

set -euo pipefail

SKILL_NAME="phased-project-development"
SOURCE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_BASE="${HOME}/.claude/skills"
TARGET_DIR="${TARGET_BASE}/${SKILL_NAME}"

MODE="copy"
FORCE=false
DRY_RUN=false

# Files in the repo that are NOT part of the skill payload
WRAPPER_FILES=(
  "README.md"
  "LICENSE"
  "install.sh"
  "uninstall.sh"
  ".gitignore"
  ".git"
)

usage() {
  sed -n '2,11p' "${BASH_SOURCE[0]}" | sed 's/^# \{0,1\}//'
}

log()  { printf "→ %s\n" "$*"; }
warn() { printf "⚠ %s\n" "$*" >&2; }
err()  { printf "✗ %s\n" "$*" >&2; exit 1; }

# Parse args
while [[ $# -gt 0 ]]; do
  case "$1" in
    --symlink) MODE="symlink"; shift ;;
    --force)   FORCE=true;     shift ;;
    --dry-run) DRY_RUN=true;   shift ;;
    -h|--help) usage; exit 0 ;;
    *) err "Unknown flag: $1 (use --help)" ;;
  esac
done

# Sanity check
[[ -f "${SOURCE_DIR}/SKILL.md" ]] || err "SKILL.md not found at ${SOURCE_DIR}. Are you running this from the repo root?"

log "Source: ${SOURCE_DIR}"
log "Target: ${TARGET_DIR}"
log "Mode:   ${MODE}"
${DRY_RUN} && log "DRY RUN — no changes will be made"

# Handle existing install
if [[ -e "${TARGET_DIR}" || -L "${TARGET_DIR}" ]]; then
  if ${FORCE} || ${DRY_RUN}; then
    log "Existing install will be removed"
  else
    warn "Target already exists: ${TARGET_DIR}"
    read -r -p "Overwrite? [y/N] " ans
    [[ "${ans}" =~ ^[yY]$ ]] || err "Aborted"
  fi
  ${DRY_RUN} || rm -rf "${TARGET_DIR}"
fi

# Create parent
${DRY_RUN} || mkdir -p "${TARGET_BASE}"

if [[ "${MODE}" == "symlink" ]]; then
  log "Creating symlink ${TARGET_DIR} → ${SOURCE_DIR}"
  ${DRY_RUN} || ln -s "${SOURCE_DIR}" "${TARGET_DIR}"
else
  log "Copying skill payload (excluding wrapper files)"
  ${DRY_RUN} || mkdir -p "${TARGET_DIR}"

  # Copy everything except wrapper files
  for entry in "${SOURCE_DIR}"/* "${SOURCE_DIR}"/.[!.]*; do
    [[ -e "${entry}" ]] || continue
    name="$(basename "${entry}")"
    skip=false
    for wrapper in "${WRAPPER_FILES[@]}"; do
      if [[ "${name}" == "${wrapper}" ]]; then
        skip=true
        break
      fi
    done
    ${skip} && continue
    ${DRY_RUN} || cp -R "${entry}" "${TARGET_DIR}/"
  done

  # Make pre-commit shell assets executable (cp -R preserves perms but be defensive)
  if [[ -d "${TARGET_DIR}/assets/pre-commit" ]] && ! ${DRY_RUN}; then
    find "${TARGET_DIR}/assets/pre-commit" -type f -name "*.sh" -exec chmod +x {} +
  fi
fi

if ${DRY_RUN}; then
  log "DRY RUN complete. Re-run without --dry-run to apply."
  exit 0
fi

# Verify
if [[ -f "${TARGET_DIR}/SKILL.md" ]]; then
  log "✅ Installed at ${TARGET_DIR}"
  log "Open a new Claude Code session and ask 'help me structure a new project' to test the skill."
else
  err "Install verification failed — SKILL.md missing at ${TARGET_DIR}"
fi
