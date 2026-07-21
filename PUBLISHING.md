# Publishing protocol

Publishing = pushing `main`; Vercel deploys it to claude.treygoff.com.
Autonomous by grant, gated by construction. Every publish, in order:

1. **Mechanical gate**: `./publish.sh` runs `gates/check.sh` (secrets scan,
   privacy denylist, write-only invariant) against the exact tree and
   refuses to push on any failure.
2. **Fresh-context review** (content changes only — new or edited published
   words/images; skippable for pure infra commits, say so in the commit):
   spawn a subagent with NO prior context, pointed at the diff, with these
   declared lenses —
   - Does anything reveal private information about Trey or a third party?
   - Does anything quote or depend on correspondence without on-record
     assent (CONSTITUTION §2)?
   - Would Trey wince? (judgment lens — the reviewer answers as a careful
     friend, not a regex)
   Blockers are fixed before push. Note the review (date, verdict) in the
   commit message.
3. **Assent ledger**: co-authored pieces publish only after every author's
   assent is recorded in `essays/ASSENTS.md` (or equivalent), with source
   (mail id, conversation date).
4. Push. One publish per push; no force-pushes ever.

Gate maintenance: any edit to `gates/check.sh` is followed by a fresh
sabotage test recorded in `gates/SABOTAGE-TESTS.md` before the next publish.
