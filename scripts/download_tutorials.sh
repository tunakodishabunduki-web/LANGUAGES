#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
urls_file="$repo_root/resources/video-urls.txt"
videos_dir="$repo_root/videos"
archive_file="$videos_dir/.downloaded.txt"

budget_gb="${VIDEO_BUDGET_GB:-5}"
budget_bytes="$((budget_gb * 1024 * 1024 * 1024))"
used_bytes=0

usage() {
  cat <<'EOF'
Usage: scripts/download_tutorials.sh [--budget-gb N]

Downloads the tutorial videos listed in resources/video-urls.txt and stores them under:
  videos/<LanguageDir>/

Also symlinks them into each language folder's videos/ directory.

Env:
  VIDEO_BUDGET_GB   total download budget (default: 5)
EOF
}

if [[ "${1:-}" == "--help" || "${1:-}" == "-h" ]]; then
  usage
  exit 0
fi
if [[ "${1:-}" == "--budget-gb" ]]; then
  budget_gb="${2:-}"
  budget_bytes="$((budget_gb * 1024 * 1024 * 1024))"
fi

mkdir -p "$videos_dir"

if ! command -v yt-dlp >/dev/null 2>&1; then
  echo "yt-dlp is required but not installed. Install with \`pip install -U yt-dlp\`" >&2
  exit 1
fi

# Pick a size-friendly *single-file* format (audio+video together) and prefer
# HTTPS progressive downloads over HLS/m3u8 (much faster/more reliable here).
#
# Note: YouTube often exposes progressive MP4 as format "18" (360p). We prefer
# that when available, otherwise fall back to the best progressive MP4 <=720p.
format_selector='18/best[ext=mp4][vcodec!=none][acodec!=none][protocol=https][height<=720]/best[ext=mp4][vcodec!=none][acodec!=none][protocol=https]/best'

lang_dir_for_label() {
  case "$1" in
    "C++"|"C_C++") echo "C_C++" ;;
    "Go") echo "Go" ;;
    "Python") echo "Python" ;;
    "Rust") echo "Rust" ;;
    "TypeScript") echo "TypeScript" ;;
    *) return 1 ;;
  esac
}

estimate_bytes() {
  # Best-effort: ask yt-dlp for the selected formats and sum their sizes.
  # If sizes are missing, returns 0.
  local url="$1"
  yt-dlp -J --no-warnings -f "$format_selector" "$url" 2>/dev/null \
    | python3 - <<'PY'
import json, sys
try:
    data = json.load(sys.stdin)
except Exception:
    print(0)
    sys.exit(0)

def pick(d, keys):
    for k in keys:
        v = d.get(k)
        if isinstance(v, int) and v > 0:
            return v
    return 0

req = data.get("requested_formats")
if isinstance(req, list) and req:
    total = 0
    for f in req:
        total += pick(f, ["filesize", "filesize_approx"])
    print(total)
else:
    print(pick(data, ["filesize", "filesize_approx"]))
PY
}

echo "Budget: ${budget_gb} GB"

while IFS=$'\t' read -r label url; do
  [[ -z "$label" || -z "$url" || "${label:0:1}" == "#" ]] && continue

  lang_dir="$(lang_dir_for_label "$label" || true)"
  if [[ -z "${lang_dir:-}" ]]; then
    echo "Skipping unknown label: $label" >&2
    continue
  fi

  # Allow '+' in filenames (e.g., "C++") but sanitize everything else.
  safe_label="${label//[^a-zA-Z0-9_+-]/_}"
  out_dir="$videos_dir/$lang_dir"
  mkdir -p "$out_dir"

  # Estimate size before downloading to keep within the total budget.
  est="$(estimate_bytes "$url" 2>/dev/null | tr -d '\r' | tail -n 1 || true)"
  if [[ "${est:-}" =~ ^[0-9]+$ ]] && [[ "$est" -gt 0 ]]; then
      if [[ $((used_bytes + est)) -gt "$budget_bytes" ]]; then
        echo "Skipping $label (estimated $est bytes) to stay under budget."
        continue
      fi
      used_bytes=$((used_bytes + est))
  fi

  output_path="$out_dir/${safe_label}.%(ext)s"
  echo "Downloading $label -> $url"
  ytdlp_args=()
  # If the selected format is single-file, ffmpeg isn't needed.
  if command -v deno >/dev/null 2>&1; then
    # YouTube extraction increasingly requires a JS runtime.
    ytdlp_args+=(--js-runtimes "deno:$(command -v deno)")
    # Recommended by yt-dlp when EJS challenges appear.
    ytdlp_args+=(--remote-components ejs:github)
  elif command -v node >/dev/null 2>&1; then
    ytdlp_args+=(--js-runtimes node)
  fi

  yt-dlp \
    --download-archive "$archive_file" \
    --format "$format_selector" \
    "${ytdlp_args[@]}" \
    -o "$output_path" \
    "$url"

  # Symlink into the language folder's videos/ directory for convenience.
  lang_videos="$repo_root/$lang_dir/videos"
  mkdir -p "$lang_videos"
  for f in "$out_dir/${safe_label}."*; do
    [[ -e "$f" ]] || continue
    base="$(basename "$f")"
    link="$lang_videos/$base"
    if [[ ! -e "$link" ]]; then
      ln -s "../../videos/$lang_dir/$base" "$link" 2>/dev/null || true
    fi
  done
done < "$urls_file"

echo "Done. Videos stored in: $videos_dir/<LanguageDir>/"
