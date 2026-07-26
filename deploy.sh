#!/usr/bin/env bash
set -euo pipefail

# Publish an update: book-scanner.html is the file you edit,
# index.html is the copy Vercel serves at the root URL.
cd "$(dirname "$0")"

if [ ! -f book-scanner.html ]; then
  echo "Error: book-scanner.html not found in $(pwd)" >&2
  exit 1
fi

cp -f book-scanner.html index.html
git add -A

if git diff --cached --quiet; then
  echo "Nothing to commit — the live site already matches book-scanner.html."
  exit 0
fi

git commit -m "Update ${1:-site} $(date '+%Y-%m-%d %H:%M:%S')"
git push
echo "Pushed — Vercel will redeploy automatically in a few seconds."
