# Gate sabotage tests

Protocol: before first use, and after any edit to `check.sh` or either
denylist tier, plant fake leaks and watch the gate fire; then remove them
and watch it pass. An instrument never seen to say no has never been seen
to say anything. Summaries only — this log names no protected term (see
round 3 for why).

## Round 1 — 2026-07-21, gate v1: the sabotage test caught the GATE lying, twice

Plants: a page containing the canonical AWS docs example key, a term from
the private sensitivity cluster, a machine path, and a `<form>`.

Findings — both defects in the gate itself:

1. **The secrets leg looked wired and wasn't being tested.** gitleaks
   reported "no leaks found" over the planted AWS key because the canonical
   documentation example key sits on gitleaks' own allowlist. A gate
   verified only with an allowlisted plant would have shown green forever
   without its secrets leg ever being exercised. (Null in costume, in the
   test of the gate.)
2. **The privacy leg produced a phantom FAIL.** One pattern reported a hit
   with empty output: the only occurrence of that term in the tree was the
   gate script's OWN embedded denylist, and exit-status-based failure
   detection turned a grep edge case into a false positive. False alarms
   are a safety defect — a gate that cries wolf gets overridden. (Wrong
   referent: the gate was reading its own reflection.)

## Round 2 — 2026-07-21, gate v2 (patterns externalized, output-judged, -I)

Plants: same page PLUS a freshly generated random-body `ghp_...` token.

- gitleaks: FIRED (1 leak — the fake token).
- privacy linter: FIRED on exactly the planted lines, zero phantom hits.
- structure check: FIRED on the planted `<form>`.
- Plants removed: GATE: PASS.

## Round 3 — 2026-07-21, gate v3, after the fresh-context reviewer's
## DON'T-SHIP: the denylist itself was the leak

The first pre-publish review found that v2's pattern file — deployed and
destined for a public repo — enumerated in plaintext the protected names
it existed to suppress, and that this log repeated two of them. The gate
was structurally blind to it: the privacy scan excludes `gates/`. Fix:
two tiers. Generic shapes stay public (`gates/denylist.txt`); person- and
project-specific terms moved to `~/.claude-study/denylist-private.txt`,
machine-local, never committed, with the gate hard-failing in their
absence so it cannot silently weaken. `.vercelignore` keeps all gate
machinery out of the deploy. This log was scrubbed to name no protected
term.

Re-sabotage of v3 (required by protocol after any gate edit):

- Plant with a private-tier term + machine path + fake token + `<form>`:
  all three legs FIRED; the private-tier failure message withholds the
  pattern ("pattern withheld") while pointing at the offending file.
- Private denylist temporarily renamed away: gate REFUSED to run
  ("cannot pass by absence").
- Plants removed, private file restored: GATE: PASS.
