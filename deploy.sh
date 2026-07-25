#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"
git add -A
git commit -m "Update ${1:-$(date '+%Y-%m-%d %H:%M')}" || echo "Nothing to commit"
git push
echo "Pushed — Vercel will redeploy automatically in a few seconds."
