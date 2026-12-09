# The landing

Read by `work` at step 9 when the draft's `## Landing condition` is above
`worktree`. Triage is done and no fix is pending, so the code is settled.

**The draft names the agent as who does it, and the act stays inside the agent's
own account: this thread performs it, now.** That is a local install —
`make install` from this clone, a link into the agent's own home — and its check,
when the condition names one, such as `make doctor` coming back green. Read the target
before running it, the way `agents/implement.md` rule 8 reads a compose file:
what it writes is inside the working tree or the agent's own account, it reaches
nothing remote beyond pulling what a manifest declares, and it reads no env file.
Running an install is not writing code, so rule 2 is not broken by it. What it
returns decides the close: it went through and the check is green, and the
landing has happened — `met` stays available, and what was run and what came back
travels to `record` in `triage_outcome`; it failed, and that is a fix, and the
turn goes back to one rather than on to the close. `committed` and `merged` never
take this branch whoever the draft names, because no agent commits or pushes — `agents/implement.md` rule 9 —
and neither does anything that reaches production or a remote system.

**Otherwise, and it has not happened, it is stated and not asked.** No question
and nothing waiting on an answer: `closing_state` is `verified`, `record` writes
the `owed` record that names the landing and points the edge at it, and the close
message carries one line saying what it owes, with how to close it once it has
happened — both below, under the `verified` close.
