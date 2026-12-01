#!/usr/bin/env bash
# fetch_transcript.sh — download transcripts (subtitles only, no video) and strip to plain text.
#
# Usage:
#   ./fetch_transcript.sh <youtube-url> [outdir]        # one video
#   ./fetch_transcript.sh --playlist <url> [outdir]     # whole channel/playlist
#
# Downloads English subtitles (manual, else auto), converts to plain text in <outdir>
# (default: ./transcripts). Legal: captions only, never the video/audio.
#
# Requires: yt-dlp.

set -euo pipefail

PLAYLIST=0
if [ "${1:-}" = "--playlist" ]; then PLAYLIST=1; shift; fi
URL="${1:?usage: fetch_transcript.sh [--playlist] <url> [outdir]}"
OUT="${2:-./transcripts}"
mkdir -p "$OUT"

# Only English, and only one track, to avoid YouTube 429 rate-limiting.
FLAGS=(--skip-download --write-subs --write-auto-subs --sub-langs "en"
       --sleep-subtitles 1 -o "$OUT/%(title)s [%(id)s].%(ext)s")
[ "$PLAYLIST" -eq 0 ] && FLAGS+=(--no-playlist)

yt-dlp "${FLAGS[@]}" "$URL"

# Strip VTT -> plain text (.txt next to each .vtt), de-duplicating repeated caption lines.
shopt -s nullglob
for vtt in "$OUT"/*.vtt; do
  txt="${vtt%.vtt}.txt"
  sed -E 's/<[^>]*>//g' "$vtt" \
    | grep -vE '^(WEBVTT|Kind:|Language:|NOTE|[0-9]{2}:[0-9]{2}:[0-9]{2}|[0-9]+$)' \
    | grep -vE '\-\->' \
    | awk 'NF' \
    | awk '!seen[$0]++' > "$txt"
  echo "txt: $txt"
done
