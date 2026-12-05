#!/usr/bin/env bash
# Sync the CV from an Overleaf download into this repo, then rebuild assets/CV.pdf.
#
# Usage (from anywhere):
#   cv/sync.sh                      # uses ~/Downloads/CV (unzipped Overleaf download)
#   cv/sync.sh ~/Downloads/CV.zip   # or a zip straight from Overleaf (Menu > Download > Source)
#   cv/sync.sh path/to/folder
#   make sync-cv [SRC=...]          # same thing via the Makefile
#
# The repo is public, so .tex files are copied WITHOUT their comments:
# \begin{comment}...\end{comment} blocks and whole-line % comments are removed.
# Put anything private only in comments in Overleaf; it never reaches GitHub.
set -euo pipefail

REPO="$(cd "$(dirname "$0")/.." && pwd)"
SRC="${1:-$HOME/Downloads/CV}"

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

if [[ -f "$SRC" && "$SRC" == *.zip ]]; then
  unzip -q "$SRC" -d "$tmp/unzipped"
  main="$(find "$tmp/unzipped" -name main.tex -not -path '*/__MACOSX/*' | head -1)"
  [[ -n "$main" ]] || { echo "error: no main.tex inside $SRC" >&2; exit 1; }
  src="$(dirname "$main")"
elif [[ -d "$SRC" ]]; then
  src="$SRC"
else
  echo "error: $SRC is neither a folder nor a .zip" >&2; exit 1
fi
[[ -f "$src/main.tex" ]] || { echo "error: no main.tex in $src" >&2; exit 1; }

echo "Syncing CV from: $src"

strip_comments() {
  perl -0pe 's/^[ \t]*\\begin\{comment\}.*?^[ \t]*\\end\{comment\}[^\n]*\n//gms; s/^[ \t]*%[^\n]*\n//gm' "$1"
}

shopt -s nullglob nocaseglob
for f in "$src"/*.tex; do
  name="$(basename "$f")"
  {
    if [[ "$name" == main.tex ]]; then
      echo "% Based on the Academic CV LaTeX Template by Dubasi Pavan Kumar (MIT / CC BY 4.0)."
      echo "% Synced from Overleaf by cv/sync.sh (comments stripped). Edit in Overleaf, not here."
    fi
    strip_comments "$f"
  } > "$REPO/cv/$name"
  echo "  $name (comments stripped)"
done
# Supporting files: images, classes, styles, bibliographies (not main.pdf / build output)
for f in "$src"/*.{png,jpg,jpeg,eps,svg,cls,sty,bib}; do
  cp "$f" "$REPO/cv/"
  echo "  $(basename "$f")"
done
shopt -u nullglob nocaseglob

# Warn about anything that still looks like a phone number
if grep -nE '\+[0-9][0-9 ]{7,}' "$REPO"/cv/*.tex; then
  echo "WARNING: the lines above look like phone numbers and would be published." >&2
fi

make -C "$REPO" cv
echo
git -C "$REPO" status --short cv assets/CV.pdf
echo "Review with 'git diff', then commit and push to publish."
