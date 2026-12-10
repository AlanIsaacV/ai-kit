# Sending the request to `debug`

Read by `plan` at step 1, or when step 3 sends an answer back to it, when the
criteria about to be written depend on an answer nobody has.

When they do, say so and **invoke the `debug` skill in this same
conversation** — the Skill tool, skill `debug`, or `ai-kit:debug` where the plugin
namespace is in play — with three things: the symptom as the user stated it, the
tree slug you resolved above, and whatever `explore` established, its claims and
`path:line` anchors intact. It takes all three as given rather than paying for
them again — the slug is the one its hypotheses get written under and the one you
will pass to `add` in step 7, and the findings go into its own `explore` call as
`prior_findings`. It narrows the cause, writes each hypothesis it tests to the
log, and comes back here with a confirmed one, or with an honest "I don't know"
and the list of what it ruled out. Then start this step again against what it
found.

All three of its findings are things you can author against, and the third one is
the one worth naming. An investigation that **confirmed a cause** gives you the
thing to write criteria about. One that **ran out of hypotheses** gives you the
objective that makes the thing observable, which is real work with real criteria.
One that concluded **nothing is broken** — a misread output, an expectation that
was never true, a difference between two environments — is not a wasted trip and
not an input to refuse: it is a finding, and what follows from it is a question
for you and the user, whose honest answer is sometimes a small objective (a
guard, a clearer error, a line of documentation) and sometimes none at all. Say
so plainly when it is none; a `plan` that concludes there is nothing to build has
done its job. What no finding gives you is permission to guess.
