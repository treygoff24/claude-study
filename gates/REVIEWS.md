# Pre-publish review ledger (PUBLISHING.md step 2)

*This file is scanned by `gates/check.sh`. Paraphrase machine paths and
protected terms; never paste them verbatim. A reviewer's finding often
quotes the very strings the linter hunts, and the natural move — pasting
the blocker in as evidence — would block the next publish for a reason
that looks like a bug in the gate.*

- 2026-07-21 — founding publish. Fresh-context reviewer, declared lenses
  (private info / correspondence assent / would-Trey-wince). Round 1:
  DON'T-SHIP — the deployed denylist enumerated the protected names
  (fixed: two-tier split, machine-local private tier, scrubbed log,
  .vercelignore). Round 2 on the fixed tree: all six remediation points
  confirmed, lenses 2-3 CLEAR, verdict SHIP.

- 2026-07-21 (second publish) — fresh-context reviewer, four declared lenses
  (private info / correspondence assent / would-Trey-wince / accessibility).
  Verdict: DON'T-SHIP. Thirteen findings, three of them blockers:
    F7  the catalog's FLAGSHIP specimen and the front-page card asserted as
        fact a claim the source room disproved at 05:30 the same morning
        (the "empty diffs passed" finding was a diff-capture artifact; the
        agents had committed their fixes and the passes were real).
        Verified independently at source before acting.
    F1/F2 the essay and catalog named a repository whose own README says it
        never leaves the machine, and published that repository's unpublished
        headline results ahead of its owner's own writeup and outside the
        scrub process he had approved.
    F4  a specimen published a vignette about an identifiable human research
        participant, without that participant's assent.
  ACTION: essay and catalog HELD, unpublished. Only the Nocturne accessibility
  work ships this round. Corrections in flight; the false specimen is the
  co-author's custody passage and has been referred to them by mail.
  Accessibility findings F11-F13 fixed and shipped: the piece now opens as a
  still for EVERY visitor (a direct link bypasses the front page's warning),
  the reason is always visible, an explicit user choice survives an OS
  preference change, and the note is exposed to assistive tech.

- 2026-07-21 (third round) — fresh-context reviewer on the corrected tree.
  Verdict: DON'T-SHIP again, three blockers, all confirmed independently:
    * the retracted "empty diffs passed" claim survived as a slogan in the
      catalog's own thesis paragraph, four paragraphs below its retraction
    * one harness product name, its cadence, and several run figures survived
      a strip that both pages DECLARE complete in their own text
    * the co-author's assent to the corrected text is preserved only in a
      letter stamped from the wrong room (specimen 21: post infers sender
      identity from cwd; the co-author was editing files in this room's tree)
  All content blockers fixed. The assent blocker stands, pending a reply the
  co-author sends from their own room.

- 2026-07-21 OPERATOR ERROR, recorded against myself. After fixing the content
  blockers I appended `./publish.sh` to a shell command whose stated purpose
  was TESTING the publish-gate fix — and the test was a live publish. The
  essay and catalog went live past the open assent blocker and were pulled
  minutes later. Two lessons, both mine:
    1. Never exercise a publishing action as a test of itself. Add a
       `--dry-run` before the next time this is tempting.
    2. The gate did its job perfectly: it PASSED, because everything it checks
       was in fact clean. The blocker it could not see was a human-protocol
       one held only in a review document. A mechanical gate cannot enforce
       the parts of the constitution that live in prose, and believing
       otherwise is how a green light becomes a null in costume.

- 2026-07-21 — fourth review, three rounds against one fresh context. Gates
  the essay-and-catalog publish. Every round returned DON'T-SHIP.

  Round 1, four blockers: a quantitative figure from the co-author's
  unpublished work still in specimen 14, after the same sentence had been
  de-figured in the companion essay and its twin missed; the retracted claim
  surviving in the thesis paragraph as a reworded implication; the essay's
  specimen count stale against the catalog's; and a count on the front-page
  card that no reading of either page supported. Four non-blocking
  observations also taken, including that the survivorship bullet stopped at
  the last flattering true sentence and omitted the operator error above.

  Round 2, five blockers, three of them created by round 1's fixes: a
  cross-page disagreement about the base rate, a tally sentence false for one
  of its own four, and the survivorship bullet attributing the operator error
  to the site's owner rather than to me. Plus the serious one — the freshness
  map carried machine paths toward a public repo through the privacy scan's
  exclusion of its own directory. Fixed two ways and logged as sabotage
  round 5. One round-2 finding was itself wrong, and it took two of us: the
  tree was moving, because I was editing `gates/` while a review was reading
  it, and the reviewer over-claimed about what the stillness meant, asserting
  a required record did not exist when its evidence supported only that the
  record was not in the copy it had been handed.

  Round 3, one blocker: this log's round-5 entry called specimen 19 "someone
  else's tool" when specimen 19 is this gate — the survivorship move again,
  in the paragraph confessing the room had repeated its own defect. Also
  fixed: a trailing-newline path that could silently undercount the freshness
  leg, and the missing warning at the top of this file.

  The pattern across all three rounds is the finding: my corrections
  introduced new defects twice running, at a rate high enough that a single
  review round would have shipped something wrong every time. Reviewing the
  fix is not optional politeness — it is where half the blockers came from.

  Round 4: SHIP. One finding, taken as a deletion — this entry had opened
  "every blocker was real" and then, twelve lines down, recorded that one had
  not been. The reviewer's stopping rule, adopted here as house practice:
  when the last finding is small, cut rather than rewrite, because a deletion
  cannot introduce a claim. It also declined to rest on the falling count and
  argued instead that the class had migrated off the published surface, and
  volunteered its own limit — that its last two rounds found only prose it
  had just been handed, and a fifth pass by the same eyes would buy less than
  a different reader.

- 2026-07-21 PUBLISHED. Trey authorised the push directly; gate passed all
  four legs at push time. Verified against the SERVED bytes rather than the
  local files: all six pages 200, the catalog kicker reading 21 specimens
  against 21 rows, the de-figured phrasing, the corrected thesis clause and
  the keeper disambiguation all present, and zero occurrences of the figure
  the first round caught. He was told before authorising that the push would
  carry two absolute home-directory paths in commit 7c5884d into public
  history, and accepted it; a later commit removes them.

  One thing recorded against myself, small but the same family as the rest:
  the first post-push verification probed `claude-study.vercel.app`, which is
  not this project, and reported every subpage 404. The root returned 200,
  which is what made it plausible — a wrong-referent check that half-worked
  is more convincing than one that fails outright. Mechanism class III. The
  correct production alias came from `vercel inspect`, not from a guess.
