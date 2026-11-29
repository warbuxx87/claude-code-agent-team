#!/usr/bin/env bash
# Install the agent team into ~/.claude.
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLAUDE_DIR="${HOME}/.claude"
AGENTS_DIR="${CLAUDE_DIR}/agents"
TARGET_MD="${CLAUDE_DIR}/CLAUDE.md"
STAMP="$(date +%Y%m%d%H%M%S)"
VERB="installed "

DRY_RUN=0
WITH_SPECIALISTS=0

usage() {
  cat <<'USAGE'
Usage: ./install.sh [options]

Copies agents/*.md into ~/.claude/agents. Existing files that would be
overwritten are backed up to <file>.bak.<timestamp> first.

If ~/.claude/CLAUDE.md does not exist, templates/CLAUDE.md is installed there.
Otherwise nothing is changed and merge instructions are printed.

Options:
  --with-specialists  Also install agents/specialists/*.md
  --dry-run           Show what would happen without changing anything
  -h, --help          Show this help
USAGE
}

for arg in "$@"; do
  case "$arg" in
    --with-specialists) WITH_SPECIALISTS=1 ;;
    --dry-run) DRY_RUN=1; VERB="would install" ;;
    -h | --help) usage; exit 0 ;;
    *) echo "Unknown option: $arg" >&2; usage >&2; exit 2 ;;
  esac
done

run() {
  if [ "$DRY_RUN" -eq 1 ]; then
    echo "[dry-run] $*"
  else
    "$@"
  fi
}

install_agent() {
  local src="$1" dest
  dest="${AGENTS_DIR}/$(basename "$src")"
  if [ -e "$dest" ]; then
    if cmp -s "$src" "$dest"; then
      echo "unchanged  $dest"
      return
    fi
    run cp -p "$dest" "${dest}.bak.${STAMP}"
    echo "backed up  $dest -> ${dest}.bak.${STAMP}"
  fi
  run cp "$src" "$dest"
  echo "${VERB}  $dest"
}

run mkdir -p "$AGENTS_DIR"

shopt -s nullglob
files=("$REPO_DIR"/agents/*.md)
if [ "$WITH_SPECIALISTS" -eq 1 ]; then
  files+=("$REPO_DIR"/agents/specialists/*.md)
fi
if [ "${#files[@]}" -eq 0 ]; then
  echo "No agent files found in ${REPO_DIR}/agents" >&2
  exit 1
fi
for f in "${files[@]}"; do
  install_agent "$f"
done

if [ -e "$TARGET_MD" ]; then
  echo
  echo "${TARGET_MD} already exists, so it was left untouched."
  echo "To use the routing playbook, merge it yourself, for example:"
  echo "  cat \"${REPO_DIR}/templates/CLAUDE.md\" >> \"${TARGET_MD}\""
else
  run cp "${REPO_DIR}/templates/CLAUDE.md" "$TARGET_MD"
  echo "${VERB}  ${TARGET_MD}"
fi

echo
if [ "$DRY_RUN" -eq 1 ]; then
  echo "Dry run complete. Nothing was changed."
else
  echo "Done. Start a new Claude Code session to pick up the agents."
fi
