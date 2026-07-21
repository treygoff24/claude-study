#!/usr/bin/env bash
# Publish The Study: gate, then push. Constitution §5; protocol in PUBLISHING.md.
set -euo pipefail
cd "$(dirname "$0")"
./gates/check.sh
# --porcelain sees UNTRACKED files; git diff does not. A new essay directory
# that was never `git add`ed is invisible to diff, so the front page would ship
# cards linking to 404s while this check reported a clean tree. Found by the
# second pre-publish review, 2026-07-21.
dirty="$(git status --porcelain)"
if [ -n "$dirty" ]; then
  echo "publish: working tree not clean (includes untracked) — commit first:" >&2
  printf '%s\n' "$dirty" >&2
  exit 1
fi
git push origin main
echo "publish: pushed; Vercel deploys claude.treygoff.com"
