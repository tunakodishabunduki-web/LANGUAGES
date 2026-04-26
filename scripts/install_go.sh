#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$repo_root"

if command -v go >/dev/null 2>&1; then
  echo "Go is already installed: $(go version)"
  exit 0
fi

if ! command -v curl >/dev/null 2>&1; then
  echo "curl is required to download Go." >&2
  exit 1
fi

os="linux"
arch="$(uname -m)"
case "$arch" in
  x86_64) arch="amd64" ;;
  aarch64|arm64) arch="arm64" ;;
  *) echo "Unsupported architecture: $arch" >&2; exit 1 ;;
esac

if [[ -z "${GO_VERSION:-}" ]]; then
  echo "Detecting latest stable Go version..."
  GO_VERSION="$(
    curl -fsSL "https://go.dev/dl/?mode=json" \
      | python3 -c 'import json,sys; data=json.load(sys.stdin); print(data[0]["version"].lstrip("go"))'
  )"
fi

tgz="go${GO_VERSION}.${os}-${arch}.tar.gz"
url="https://go.dev/dl/${tgz}"
tmp_dir="$(mktemp -d)"

echo "Downloading: $url"
curl -fL --retry 5 --retry-delay 2 -o "${tmp_dir}/${tgz}" "$url"

echo "Installing to: tools/go/"
rm -rf tools/go
mkdir -p tools
tar -C tools -xzf "${tmp_dir}/${tgz}"
mv tools/go tools/go.tmp && mv tools/go.tmp tools/go

rm -rf "$tmp_dir"

echo "Go installed:"
echo "  $(tools/go/bin/go version)"
echo
echo "Next:"
echo "  source tools/env.sh"
echo "  go version"

