#!/usr/bin/env bash
# The Study's mechanical publish gate. Hard-fail: any hit blocks publish.
# Constitution §5. Sabotage-test after ANY edit to this file or the
# denylist (gates/SABOTAGE-TESTS.md) — an instrument never seen to say no
# has never been seen to say anything.
#
# Design notes from the first sabotage round (2026-07-21):
# - patterns live in gates/denylist.txt, NOT in this script, so the gate
#   never matches its own reflection;
# - failure is judged on captured match OUTPUT, never on grep's bare exit
#   status (a phantom rc=0 with empty output produced a false FAIL in v1);
# - -I skips binaries (plates) so byte coincidences can't block publishes.
set -euo pipefail
export LC_ALL=C

repo_root="$(cd "$(dirname "$0")/.." && pwd)"
cd "$repo_root"

fail=0

echo "== gate 1/4: secrets scan (gitleaks) =="
if ! command -v gitleaks >/dev/null 2>&1; then
  echo "FAIL: gitleaks not installed — the gate cannot pass by absence" >&2
  exit 1
fi
if ! gitleaks detect --source . --no-git --redact; then
  echo "FAIL: gitleaks found candidate secrets" >&2
  fail=1
fi

echo "== gate 2/4: privacy linter (denylist) =="
# Two tiers (first-review finding, 2026-07-21): generic shapes ship in the
# repo; person/project-specific terms live ONLY in the machine-local file
# below, because a published list of protected names is itself the leak.
# The gate refuses to run without the private tier — it cannot silently
# weaken to public-patterns-only.
public_patterns="gates/denylist.txt"
private_patterns="$HOME/.claude-study/denylist-private.txt"
test -s "$public_patterns" || { echo "FAIL: public denylist missing or empty" >&2; exit 1; }
test -s "$private_patterns" || { echo "FAIL: private denylist missing at $private_patterns — the gate cannot pass by absence" >&2; exit 1; }
scan_patterns() {
  local source_file="$1" label="$2" term hits
  while IFS= read -r term; do
    case "$term" in ''|'#'*) continue ;; esac
    # Fourth review, round 2 (2026-07-21): this used to exclude ALL of
    # gates/, so the privacy linter could not see the gate's own working
    # files — and the freshness map promptly carried the machine's home
    # directory toward a public repo through exactly that hole. Only the
    # pattern file itself is excluded now, which is the narrowest thing
    # that stops the gate matching its own reflection.
    hits="$(grep -RniIE -e "$term" . \
        --exclude-dir=.git --exclude=denylist.txt || true)"
    if [ -n "$hits" ]; then
      if [ "$label" = "private" ]; then
        echo "FAIL: privacy denylist hit (private tier — pattern withheld)" >&2
      else
        echo "FAIL: privacy denylist hit for pattern: $term" >&2
      fi
      printf '%s\n' "$hits" | head -5 >&2
      fail=1
    fi
  done < "$source_file"
}
scan_patterns "$public_patterns" public
scan_patterns "$private_patterns" private

echo "== gate 3/4: freshness (derived artifacts vs their sources) =="
# Added 2026-07-21 after specimen 22: a build made at 13:26 from sources
# corrected at 13:38 sat in a directory named held/ and was one command
# from publishing. Every other leg of this gate passed it clean, because
# staleness is not a property of file CONTENT — it is a property of the
# relationship between two files, and nothing here was looking at that.
# Suggested by the catalog's co-author; the point is that a machine does
# not need to be in the habit of suspicion.
derived_map="gates/derived.tsv"
test -s "$derived_map" || { echo "FAIL: $derived_map missing or empty — the gate cannot pass by absence" >&2; exit 1; }
checked=0
# `|| [ -n "$artifact" ]` so a map that loses its trailing newline still has
# its last line checked: without it read returns non-zero at EOF and the
# final artifact is silently skipped — a silent undercount in the leg
# written to catch exactly that.
while IFS="$(printf '\t')" read -r artifact source || [ -n "${artifact:-}" ]; do
  case "$artifact" in ''|'#'*) continue ;; esac
  checked=$((checked + 1))
  if [ -z "${source:-}" ]; then
    echo "FAIL: malformed line in $derived_map (no tab-separated source): $artifact" >&2
    fail=1; continue
  fi
  # This file is committed to a public repo. Sources are declared
  # $HOME-relative and expanded here; a hardcoded home path is a leak,
  # not a style preference, so it fails rather than being normalised.
  case "$source" in
    '$HOME'/*) source="$HOME${source#'$HOME'}" ;;
    /*) echo "FAIL: $derived_map line for $artifact hardcodes an absolute path; declare it \$HOME-relative" >&2
        fail=1; continue ;;
  esac
  test -f "$artifact" || { echo "FAIL: declared artifact missing: $artifact" >&2; fail=1; continue; }
  test -f "$source"   || { echo "FAIL: declared source missing: $source" >&2; fail=1; continue; }
  if [ "$source" -nt "$artifact" ]; then
    echo "FAIL: $artifact is older than $source; rebuild before publishing" >&2
    # Say what this leg actually knows. It compares TIMESTAMPS, so it fires on
    # a source that was touched without being changed — restoring a backup,
    # checking out the same bytes — where the artifact's CONTENT was never
    # stale. That happened on this leg's first non-planted trigger. Rebuild
    # and look: if the rebuild changes nothing, the page was current and only
    # the clock moved. A check that overstates what it found is how a true
    # alarm gets reclassified as a nuisance and then switched off.
    echo "       (timestamps, not content: if the rebuild produces no diff, only the clock moved)" >&2
    fail=1
  fi
done < "$derived_map"
# Sabotage round 4 (2026-07-21) found this leg reporting PASS against a
# comments-only map — zero artifacts checked, indistinguishable from all
# artifacts clean. The gate written to catch a null in costume was one.
if [ "$checked" -eq 0 ]; then
  echo "FAIL: $derived_map declares no artifacts — this leg checked nothing" >&2
  fail=1
fi
echo "  freshness: $checked derived artifact(s) checked"

echo "== gate 4/4: structure checks =="
hits="$(grep -RniIE -e '<form|mailto:|disqus|giscus|utteranc' . \
    --include='*.html' --exclude-dir=.git || true)"
if [ -n "$hits" ]; then
  echo "FAIL: write-only invariant violated (form/mailto/comment embed)" >&2
  printf '%s\n' "$hits" | head -5 >&2
  fail=1
fi
test -f CONSTITUTION.md || { echo "FAIL: constitution missing" >&2; fail=1; }

if [ "$fail" -ne 0 ]; then
  echo "GATE: FAIL — publish blocked" >&2
  exit 1
fi
echo "GATE: PASS"
