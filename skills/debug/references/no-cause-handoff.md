# Handing over without a cause

Read by `debug` at step 9 when the finding is "no confirmed cause" or "nothing is
broken".

An investigation that ended without a cause hands over the same way, and what
`plan` sizes is different: usually the objective that makes the thing observable
— the instrumentation, the trace, the log field that the next investigation needs
and hard rule 6 would not let you add here.

**When the finding is that nothing is broken** — a misread output, an expectation
that was never true, a difference between two environments — say that plainly,
and hand it over anyway. Whether anything should be built out of it is a real
question with real answers — a guard, a clearer error, a line of documentation,
or nothing at all — and it is the same question `plan` asks about every finding,
with the user, using the sizing test that lives there. Deciding "no work follows"
from here would be this skill sizing the work after all, which rule 7 gives away
on purpose, and it would do it in the one case where the evidence is thinnest.

So there is no exit from this step that skips the handoff. The investigation ends
by invoking `plan`, whichever of the three findings it reached; the hypotheses are
already on disk with their verdicts, which is what says it concluded rather than
stalled, and `plan` is free to conclude that nothing needs building.
