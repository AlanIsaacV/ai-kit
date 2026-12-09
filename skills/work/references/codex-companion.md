# The optional Codex companion

Read by `work` at step 5, under **Claude Code can send a part to the optional
Codex companion**, when the orchestrator is Claude Code and a part goes to Codex
rather than to `implement`. What follows is that subsection.

This subsection applies only when the orchestrator is Claude Code and chooses
the optional Codex executor. When the orchestrator is Codex, launch its native
`ai-kit-implement` role through the host runtime and skip this subsection; no
companion plugin is required.

A part's executor is a choice, and `implement` is the default: it is the one
that already knows this contract, reads the draft itself and writes its own
`deviation` and `gotcha` records without being told how. Codex is the other
executor, and a part goes to it when the user asks for it, or when a part came
back `blocked` and a *different* model is worth putting against that wall rather
than the same one twice.

Codex is reached through its companion runtime, from this thread's Bash. That is
not this thread writing production code — rule 2 is about who does the work, and
the work is still being done somewhere else. What this thread must not do is open
the editor itself.

Find the runtime and read the path back, rather than assuming where the plugin
landed:

```bash
ls "$HOME"/.claude/plugins/marketplaces/*/plugins/codex/scripts/codex-companion.mjs
```

Nothing printed means the Codex plugin is not installed here and `implement` is
the only executor there is. Say that in a line and carry on with it — a fallback
nobody is told about is a fallback that looks like a choice.

With the path in hand, one run per part, pasted literally:

```bash
node <the path that printed> task --write --fresh --background '<the handover, as prose, ending in the return contract>'
```

- `--write` or Codex will not edit anything. A part without it is a part that
  reads the objective and changes nothing.
- `--fresh` because each part is its own run. Resuming would hand one part the
  previous part's thread and the file boundaries that came with it.
- `--background` whenever more than one part is in flight: a foreground run
  blocks this thread until it finishes, which serializes exactly what the split
  was for. It prints a job id — `status <job-id>` says whether it is still
  running, `result <job-id>` returns its final message once it is not. A single
  Codex part with nothing running beside it can go foreground and return
  directly.

A companion-launched Codex part does not automatically receive this skill or
the `implement` contract, so **everything
`implement` gets from its own definition has to be in the prompt text**: the
objective, the draft path, this part's `scope`, the constraints, and the rules
that actually bind — stay inside the draft's scope, match the code around you,
no commits, nothing under `docs/`, no tests that only prove their own mocks
work. The `memory` commands go in the same way, with the plan slug already filled
in, when you want deviations and gotchas recorded from that part: Codex has a
shell and will run them, and it will not invent them.

End the prompt by asking for the same JSON object `implement` returns, and read
it off the **last line** of what comes back — everything above it is the
runtime's progress log. A Codex run that ends without that JSON is a part you
have no result for: treat it as `partial` and bring it to the user rather than
reconstructing one from the log.

A Codex part writes into the same worktree as the `implement` parts beside it,
so it is under the same non-conflict rule as everything else. Which executor ran
a part changes nothing about what may open which file.
