# Pre-publish review ledger (PUBLISHING.md step 2)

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
