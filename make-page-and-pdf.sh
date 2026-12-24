#!/bin/sh
# Makes statistical-analysis.html, and then prints that page to statistical-analysis.pdf with Google Chrome.
cd "$(dirname "$0")" || exit 1
quarto render statistical-analysis.qmd </dev/null || exit 1
"/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" --headless=new --user-data-dir="$(mktemp -d)" \
  --virtual-time-budget=8000 --no-pdf-header-footer \
  --print-to-pdf="$PWD/statistical-analysis.pdf" "file://$(echo "$PWD" | sed 's/ /%20/g')/statistical-analysis.html" 2>/dev/null
ls statistical-analysis.html statistical-analysis.pdf
