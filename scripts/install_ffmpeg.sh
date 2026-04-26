#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$repo_root"

if command -v ffmpeg >/dev/null 2>&1; then
  echo "ffmpeg is already installed: $(ffmpeg -version | head -n 1)"
  exit 0
fi

if ! command -v curl >/dev/null 2>&1; then
  echo "curl is required to download ffmpeg." >&2
  exit 1
fi
if ! command -v tar >/dev/null 2>&1; then
  echo "tar is required to install ffmpeg." >&2
  exit 1
fi
if ! command -v xz >/dev/null 2>&1; then
  echo "xz is required to install ffmpeg." >&2
  exit 1
fi

arch="$(uname -m)"
case "$arch" in
  x86_64) arch_slug="amd64" ;;
  aarch64|arm64) arch_slug="arm64" ;; # best-effort; may not exist on the source
  *) echo "Unsupported architecture: $arch" >&2; exit 1 ;;
esac

# Static builds. If this URL ever changes, we can swap sources.
url="https://johnvansickle.com/ffmpeg/releases/ffmpeg-release-${arch_slug}-static.tar.xz"
tmp_dir="$(mktemp -d)"

echo "Downloading: $url"
curl -fL --retry 5 --retry-delay 2 -o "$tmp_dir/ffmpeg.tar.xz" "$url"

echo "Installing to: tools/ffmpeg/"
rm -rf tools/ffmpeg
mkdir -p tools/ffmpeg
tar -C "$tmp_dir" -xJf "$tmp_dir/ffmpeg.tar.xz"

extracted="$(find "$tmp_dir" -maxdepth 1 -type d -name 'ffmpeg-*static' | head -n 1)"
if [[ -z "${extracted:-}" ]]; then
  echo "Could not locate extracted ffmpeg directory." >&2
  exit 1
fi

mkdir -p tools/ffmpeg/bin
cp -f "$extracted/ffmpeg" "$extracted/ffprobe" tools/ffmpeg/bin/

rm -rf "$tmp_dir"

echo "ffmpeg installed:"
echo "  $(tools/ffmpeg/bin/ffmpeg -version | head -n 1)"
echo
echo "Next:"
echo "  source tools/env.sh"
echo "  ffmpeg -version"

