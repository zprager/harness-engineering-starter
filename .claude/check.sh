#!/usr/bin/env bash
# The harness spine: stack-agnostic format / lint / typecheck.
# Auto-detects the project type from config files. Missing tools are skipped
# silently; only genuine lint/type errors cause a non-zero exit.
#
# Usage:
#   check.sh format-file <path>   # format a single file (used by the edit hook)
#   check.sh verify               # full lint + typecheck gate (used by /done + Stop hook)
set -uo pipefail

ROOT="${CLAUDE_PROJECT_DIR:-$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)}"
cd "$ROOT" || exit 0

have() { command -v "$1" >/dev/null 2>&1; }
# npm script defined?
npm_script() { [ -f package.json ] && node -e "process.exit(require('./package.json').scripts?.['$1']?0:1)" 2>/dev/null; }

# ---------------------------------------------------------------- format one file
format_file() {
  local f="$1"
  [ -f "$f" ] || exit 0
  case "$f" in
    *.js|*.jsx|*.ts|*.tsx|*.mjs|*.cjs|*.json|*.css|*.scss|*.md|*.html|*.yaml|*.yml)
      if [ -f package.json ]; then npx --no-install prettier --write "$f" >/dev/null 2>&1 || true; fi ;;
    *.py)
      if have ruff; then ruff format "$f" >/dev/null 2>&1 || true
      elif have black; then black -q "$f" >/dev/null 2>&1 || true; fi ;;
    *.cs)
      if have dotnet; then dotnet format --include "$f" >/dev/null 2>&1 || true; fi ;;
    *.go)  have gofmt && gofmt -w "$f" >/dev/null 2>&1 || true ;;
    *.rs)  have rustfmt && rustfmt "$f" >/dev/null 2>&1 || true ;;
  esac
  exit 0
}

# ---------------------------------------------------------------- full verify gate
verify() {
  local fail=0 ran=0

  # ---- Node / TypeScript
  if [ -f package.json ]; then
    if npm_script typecheck;     then ran=1; echo "▶ typecheck"; npm run -s typecheck || fail=1
    elif [ -f tsconfig.json ] && { have tsc || [ -d node_modules/typescript ]; }; then
      ran=1; echo "▶ tsc --noEmit"; npx --no-install tsc --noEmit || fail=1; fi

    if npm_script lint;          then ran=1; echo "▶ lint"; npm run -s lint || fail=1
    elif [ -d node_modules/eslint ]; then
      ran=1; echo "▶ eslint"; npx --no-install eslint . || fail=1; fi
  fi

  # ---- Python
  if have ruff; then ran=1; echo "▶ ruff check"; ruff check . || fail=1; fi
  if have mypy && { [ -f mypy.ini ] || grep -q '\[tool.mypy\]' pyproject.toml 2>/dev/null; }; then
    ran=1; echo "▶ mypy"; mypy . || fail=1
  elif have pyright; then ran=1; echo "▶ pyright"; pyright || fail=1; fi

  # ---- .NET
  if have dotnet && ls ./*.sln ./*.csproj >/dev/null 2>&1; then
    ran=1; echo "▶ dotnet build"; dotnet build --nologo -v q || fail=1; fi

  if [ "$ran" = 0 ]; then echo "(no toolchain detected yet — nothing to verify)"; fi
  return $fail
}

case "${1:-verify}" in
  format-file) format_file "${2:?path required}" ;;
  verify)      verify ;;
  *) echo "usage: check.sh {format-file <path>|verify}" >&2; exit 2 ;;
esac
