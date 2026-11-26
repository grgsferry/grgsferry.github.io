#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"
MSG="${1:-Update site}"

echo "==> 1/2 Pushing source (eleventy branch)"
git add -A
git commit -m "$MSG" || echo "Nothing to commit in source"
git push origin eleventy

echo "==> 2/2 Building and pushing generated pages (gh-pages branch)"
npm run build
cd _site
git add -A
git commit -m "Deploy Eleventy build" || echo "No changes to deploy"
git push origin HEAD:gh-pages

echo "Done."
