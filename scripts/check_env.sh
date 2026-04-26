#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$repo_root"

have() { command -v "$1" >/dev/null 2>&1; }

if [[ -f "tools/env.sh" ]]; then
  # Include repo-local tools (./.venv/bin, ./node_modules/.bin, ./tools/go/bin) if available.
  # This makes the report match how you'd work in this repo day-to-day.
  # shellcheck disable=SC1091
  source "tools/env.sh" || true
fi

echo "Repo: $repo_root"
echo "OS:   $(. /etc/os-release 2>/dev/null; echo "${PRETTY_NAME:-unknown}")"
echo

check() {
  local name="$1"
  local cmd="$2"
  if have "$name"; then
    local out=""
    if out="$(eval "$cmd" 2>/dev/null | head -n 1)"; then
      echo "[OK] $name: ${out:-present}"
    else
      echo "[!!] $name: present, but '$cmd' failed"
    fi
  else
    echo "[--] $name: missing"
  fi
}

check git "git --version"
check python3 "python3 --version"
check pip "pip --version"
check node "node --version"
check npm "npm --version"
check tsc "tsc -v"
check go "go version"
check gcc "gcc --version"
check g++ "g++ --version"
check clang "clang --version"
check cmake "cmake --version"
check make "make --version"
check gdb "gdb --version"
check valgrind "valgrind --version"
check rustc "rustc --version"
check cargo "cargo --version"
check solc "solc --version"
check solcjs "solcjs --version"
check forge "forge --version"

echo
echo "Tip: run ./scripts/setup_tools.sh to install local Python + Node dev tools."
