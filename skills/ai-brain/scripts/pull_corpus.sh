#!/usr/bin/env bash
# pull_corpus.sh — download the full raw corpus locally (see corpus/MANIFEST.md).
# Output goes to ../corpus (gitignored). Legal sources only: free PDF, free code, captions.
#
# Usage:
#   ./pull_corpus.sh              # everything
#   ./pull_corpus.sh pdf code     # only selected IDs (pdf|code|yt)
#
# Requires: curl, git, yt-dlp, pdftotext (poppler).

set -euo pipefail
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CORPUS="$HERE/../corpus"
mkdir -p "$CORPUS"
WANT="${*:-pdf code yt}"
has(){ [[ " $WANT " == *" $1 "* ]]; }

if has pdf; then
  echo "== Hitchhiker's Guide to Agentic AI (arXiv) =="
  curl -L --fail -o "$CORPUS/hitchhikers.pdf" "https://arxiv.org/pdf/2606.24937"
  command -v pdftotext >/dev/null && pdftotext "$CORPUS/hitchhikers.pdf" "$CORPUS/hitchhikers.txt" || true
fi

if has code; then
  echo "== Raschka: Build a LLM from Scratch (code) =="
  if [ -d "$CORPUS/LLMs-from-scratch/.git" ]; then
    git -C "$CORPUS/LLMs-from-scratch" pull --ff-only
  else
    git clone --depth 1 https://github.com/rasbt/LLMs-from-scratch "$CORPUS/LLMs-from-scratch"
  fi
fi

if has yt; then
  echo "== YouTube transcripts (captions only) =="
  CH=(
    "https://www.youtube.com/@3blue1brown"
    "https://www.youtube.com/@aiDotEngineer"
    "https://www.youtube.com/@DwarkeshPatel"
    "https://www.youtube.com/@LatentSpacePod"
    "https://www.youtube.com/@CognitiveRevolutionPodcast"
  )
  for c in "${CH[@]}"; do
    name="$(basename "$c")"
    echo "-- $name (rate-limited; be patient)"
    "$HERE/fetch_transcript.sh" --playlist "$c" "$CORPUS/transcripts/$name" || \
      echo "   (partial/failed for $name — rerun later; YouTube 429 is common)"
  done
fi

echo "Done. Raw corpus in: $CORPUS (gitignored)."
