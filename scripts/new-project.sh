#!/usr/bin/env bash
# Bootstrap a fresh project from this starter.
# Usage: clone the starter, cd into it, then:  ./scripts/new-project.sh <name>
set -euo pipefail

name="${1:-}"
[ -z "$name" ] && { echo "usage: ./scripts/new-project.sh <project-name>"; exit 1; }

# Reset git history so the new project starts clean.
rm -rf .git
git init -q

# Stamp the project name into CLAUDE.md and README.
tmp=$(mktemp)
sed "s|^# CLAUDE.md|# CLAUDE.md — ${name}|" CLAUDE.md > "$tmp" && mv "$tmp" CLAUDE.md

git add -A
git commit -qm "chore: bootstrap ${name} from starter-blaze-dev"
echo "✓ ${name} initialized. Open it in Claude Code and start with /spec."
