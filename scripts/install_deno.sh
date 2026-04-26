#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$repo_root"

if command -v deno >/dev/null 2>&1; then
  echo "deno is already installed: $(deno --version | head -n 1)"
  exit 0
fi

if ! command -v curl >/dev/null 2>&1; then
  echo "curl is required to download deno." >&2
  exit 1
fi
if ! command -v unzip >/dev/null 2>&1; then
  echo "unzip is required to install deno." >&2
  exit 1
fi

arch="$(uname -m)"
case "$arch" in
  x86_64) zip_name="deno-x86_64-unknown-linux-gnu.zip" ;;
  aarch64|arm64) zip_name="deno-aarch64-unknown-linux-gnu.zip" ;;
  *) echo "Unsupported architecture: $arch" >&2; exit 1 ;;
esac

url="https://github.com/denoland/deno/releases/latest/download/${zip_name}"
tmp_dir="$(mktemp -d)"

echo "Downloading: $url"
curl -fL --retry 5 --retry-delay 2 -o "$tmp_dir/deno.zip" "$url"

echo "Installing to: tools/deno/"
rm -rf tools/deno
mkdir -p tools/deno
unzip -q "$tmp_dir/deno.zip" -d tools/deno
chmod +x tools/deno/deno

rm -rf "$tmp_dir"

echo "deno installed:"
echo "  $(tools/deno/deno --version | head -n 1)"
echo
echo "Next:"
echo "  source tools/env.sh"
echo "  deno --version"

