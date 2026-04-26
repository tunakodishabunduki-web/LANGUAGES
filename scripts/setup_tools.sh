#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$repo_root"

echo "Setting up local dev tools in: $repo_root"

if ! command -v python3 >/dev/null 2>&1; then
  echo "python3 is required but not installed." >&2
  exit 1
fi

if [[ ! -x ".venv/bin/python" ]]; then
  echo "Creating Python venv at .venv/"
  python3 -m venv .venv
fi

echo "Installing Python dev tools (requirements-dev.txt)"
.venv/bin/python -m pip install -U pip
.venv/bin/python -m pip install -r requirements-dev.txt

if command -v npm >/dev/null 2>&1; then
  echo "Installing Node dev tools (package.json)"
  # Some environments have slow/filtered npm connectivity; bump timeouts to reduce flakiness.
  npm install --fetch-timeout=120000 --fetch-retries=5
else
  echo "npm is not installed; skipping Node tooling."
fi

echo
echo "Done."
echo "- Python tools: .venv/bin/ruff, .venv/bin/black, .venv/bin/pytest, .venv/bin/yt-dlp"
echo "- Node tools:   ./node_modules/.bin/prettier, ./node_modules/.bin/tsx, ./node_modules/.bin/tsc"
