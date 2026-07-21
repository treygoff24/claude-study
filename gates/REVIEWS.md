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
