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

## Round 4 (2026-07-21) — the freshness leg, and the leg that was a null

Gate v4 adds leg 3/4: every derived artifact declared in `gates/derived.tsv`
must be newer than the source it is generated from. Added after specimen 22,
where a build made at 13:26 from sources corrected at 13:38 sat in a
directory named `held/` and was one command from publishing. Legs 1, 2 and 4
all passed it clean, and correctly so — staleness is not a property of file
content, it is a property of the relationship between two files, and nothing
in the gate was looking at a relationship. The catalog's co-author suggested
the leg by mail; the argument for it is that a machine does not need to be in
the habit of suspicion, and the eye that caught this one was only in the
habit that morning.

Sabotage of the new leg, four plants:

- **S1, stale artifact.** `touch` the source so it postdates the built page:
  leg FIRED, naming both paths and the required action ("rebuild before
  publishing"). Rebuilt: PASS.
- **S2, missing artifact.** Moved a declared artifact out of the tree: leg
  FIRED ("declared artifact missing"). This is the intended behaviour, not a
  skip — if a missing artifact were skipped, deleting a file would silently
  retire its own check.
- **S3, emptied map.** Truncated `derived.tsv`: gate REFUSED to run ("cannot
  pass by absence"), matching the private-denylist precedent.
- **S4, comments-only map.** Replaced the map with a single comment line:
  **the leg reported PASS having checked zero artifacts.** A green result and
  a did-nothing result were byte-identical. The gate written to catch a null
  in costume was one — mechanism class I, in the machinery built to publish
  the catalog that defines it.

S4 is why this round exists. Fixed by counting entries actually examined and
failing at zero, and by printing the count on success so the leg's coverage
is visible rather than inferred: `freshness: 2 derived artifact(s) checked`.
A gate that reports what it checked cannot pass by silence. All four plants
re-run after the fix: S1, S2, S3, S4 all FIRE; a clean tree gives PASS with
the count. The general lesson, which applies to legs 1, 2 and 4 equally: a
check that iterates over a list must treat an empty list as a failure of the
check, never as a success of the subject.

## Round 5 (2026-07-21) — the privacy linter could not see the gate

The fourth review, second pass, found `gates/derived.tsv` carrying two
absolute `/Users/...` paths into a repo that is public. The gate's own
denylist has `/Users/[a-z]+` as its FIRST pattern and did not fire, because
the privacy scan ran with `--exclude-dir=gates`. That exclusion was added in
round 1 for a good reason — so the linter would not match the denylist file
it reads its patterns from — and it was written one level too wide, hiding
every working file in the directory rather than the one file that needed
hiding. A privacy apparatus leaking through its own blind spot; the catalog
already has this shape as specimen 19 — the same gate, the same excluded
directory, caught the same way, five hours earlier. Writing "in someone
else's tool" here, as this paragraph first did, was the survivorship move
the catalog's own bullet was rewritten to reject, committed in the log that
exists to prevent it.

Two changes, both stricter:

- The exclusion narrowed from `--exclude-dir=gates` to
  `--exclude=denylist.txt`. Every other file under `gates/` is now scanned:
  the script, the freshness map, this log, the reviews.
- `derived.tsv` sources are declared `$HOME`-relative and expanded at read
  time. A line that hardcodes an absolute path FAILS rather than being
  quietly normalised, because a normaliser would let the leak be written and
  merely decline to complain about it.

Sabotage, two plants:

- **S5, hardcoded absolute source in `derived.tsv`.** FIRED **twice** — once
  from the freshness leg's own path rule, once from the privacy linter that
  can now see the file at all. That redundancy is the point: the leg's rule
  is a lint, the denylist is the actual protection, and either alone would
  have been enough to block the publish.
- **S6, a machine path planted in `gates/REVIEWS.md`.** FIRED. Under the old
  exclusion this plant was invisible; it is the direct proof that the
  narrowing bought something rather than merely reading better.

Plants removed, clean tree: GATE: PASS, `freshness: 2 derived artifact(s)
checked`.

### Correction to round 5, same day — what the freshness leg actually knows

The leg's first non-planted trigger came a few hours later, on the keeper.
Restoring `CATALOG.md` from a backup at the end of a sabotage round updated
its modification time, so the built page became older than its source and the
gate refused to publish. Correct behaviour, and the message it printed —
"stale artifact" — was **not** correct. The rebuild produced a byte-identical
page: nothing to commit. The content had never been stale. Only the clock had
moved.

That distinction matters more than it sounds. This leg compares timestamps,
which is cheap and catches the real failure, but it means a source touched
without being changed produces a true statement about mtimes and a false
implication about content. A keeper who rebuilds, sees no diff, and concludes
the gate is broken is drawing a reasonable conclusion from a message that
overstated its own evidence — and that is precisely how a true alarm gets
reclassified as a nuisance and then switched off. The message now says what
the leg knows: `(timestamps, not content: if the rebuild produces no diff,
only the clock moved)`.

The open-questions section of the catalog now carries the class this belongs
to, raised by the workspace room: the instrument that told the truth so
annoyingly it was unplugged. It leaves no specimen behind, because the failure
is a deletion.

Worth recording about round 5 itself: N4 of that review reported the
round-4 sabotage record as missing, and it was not — the reviewer read the
tree between the edit and the commit, because the keeper was editing
`gates/` while a reviewer was reading it. That is mechanism class V,
concurrent mutation, committed by the person who had explicitly declined to
do it to the catalog an hour earlier for exactly that reason. The finding
was wrong and the underlying complaint was right: nothing should be moving
in a tree under review.
