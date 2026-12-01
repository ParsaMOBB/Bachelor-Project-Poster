#!/usr/bin/env sh
set -eu
cd "$(dirname "$0")"
latexmk -xelatex -output-directory=build main.tex
echo "Built: $(pwd)/build/main.pdf"
if command -v pdftoppm >/dev/null 2>&1; then pdftoppm -r 72 -png -singlefile build/main.pdf assets/poster-preview-en; fi
