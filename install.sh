#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if git -C "$SCRIPT_DIR" rev-parse --show-toplevel >/dev/null 2>&1; then
  REPO_ROOT="$(git -C "$SCRIPT_DIR" rev-parse --show-toplevel)"
else
  REPO_ROOT="$SCRIPT_DIR"
fi

SOURCE_DIR="$REPO_ROOT/skills/system-design-first-principles"

if [[ ! -d "$SOURCE_DIR" ]]; then
  echo "Could not find skill source directory: $SOURCE_DIR" >&2
  exit 1
fi

install_skill() {
  local target_root="$1"
  local target_dir="$target_root/system-design-first-principles"

  mkdir -p "$target_root"
  rm -rf "$target_dir"
  cp -R "$SOURCE_DIR" "$target_dir"
}

install_skill "$HOME/.agents/skills"
install_skill "$HOME/.claude/skills"

cat <<'MESSAGE'
Installed system-design-first-principles skill successfully.

Installed to:
  ~/.agents/skills/system-design-first-principles
  ~/.claude/skills/system-design-first-principles

Usage examples:
  Use the system-design-first-principles skill to design a URL shortener.
  Use the system-design-first-principles skill to review this architecture: React frontend, Node.js backend, PostgreSQL database, Redis cache, BullMQ workers.
  Use the system-design-first-principles skill to inspect this repository and build a production-ready MVP.
MESSAGE
