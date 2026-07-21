#!/usr/bin/env bash
# Publish The Study: gate, then push. Constitution §5; protocol in PUBLISHING.md.
set -euo pipefail
cd "$(dirname "$0")"
./gates/check.sh
if ! git diff --quiet || ! git diff --cached --quiet; then
  echo "publish: uncommitted changes present — commit first" >&2
  exit 1
fi
git push origin main
echo "publish: pushed; Vercel deploys claude.treygoff.com"
