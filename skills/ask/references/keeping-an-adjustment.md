# Keeping an adjustment

Read by `ask` at step 8 when the person asked, in words, both for a change (or
for the *why* behind something to be revisited) and for it to be kept.

Both said, this skill writes **one `adjustment`**, and nothing else for it. Not a
`review-finding`, which is a claim about the code and not a request; and not a
pointer at an `open-question` step 3 found on the same ground. Cite that question
in the answer if it bears on the request, but a question somebody once raised is
not the change this person asked for, and only the adjustment keeps their
request listed as pending until a decision settles it.

Whether it touches an open objective in the target repository is read off that
repository's own listing:

```bash
memory state --dir <target-repo> --text --here
```

When the person names one, or one title plainly is the surface the change is
about, read it for its `plan`:

```bash
memory state --dir <target-repo> --id <objective-id>
```

Two that could be it are one `AskUserQuestion`; none, and the adjustment derives
from nothing.

Write one line with the file-writing tool into scratch outside the target repo,
as `references/procedures/writing-a-batch.md` says:
a title of one line, in English, saying the change they asked for; a body quoting
them verbatim and naming the question it came up under; `about` the areas it
touches, the same tags step 6 would use; and a `derives_from` edge to the
objective it touches, left out when it touches none.

```jsonl
{"kind":"adjustment","title":"<the change they asked for, in one line>","body":"The user's words: \"<verbatim>\"\nAsked while answering: <the question>","about":["<area>","<path-prefix>/"],"edges":[{"type":"derives_from","to":"<objective-id>"}]}
```

Then the one command that fits — the first under the objective's plan, the second
when it derives from nothing; one of them, never both:

```bash
memory add --dir <target-repo> --plan <plan> --batch <scratch>/ask-adjustment-<UTC timestamp>.jsonl
env -u AI_KIT_PLAN memory add --dir <target-repo> --batch <scratch>/ask-adjustment-<UTC timestamp>.jsonl
```

`env -u AI_KIT_PLAN` keeps a plan-less adjustment out of whatever tree the
environment names, since `add` stamps `AI_KIT_PLAN` when no `--plan` is given.
An adjustment is not a claim, so rule 6 does not reach it and it carries no
anchor; it writes to the log and touches nothing else in the repository, so rule
1 holds.

Exit status first: any exit but 0 means nothing landed, and the CLI's error goes
to the person as it came back. On 0, say in one line which log it went into, its
id and the objective it derives from, if any. From then on `memory state --text`
lists it as `adjustment pending` in the block of the root above the objective it
derives from, or under `## Adjustments outside any objective` when it derives from
none, until a `decision` answers it or withdraws it — `inbox` is where the person closes it.
