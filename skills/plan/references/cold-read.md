# The cold read

Read by `plan` at step 5, once any draft is written — root, parent or
executable — and before step 6's first message.

Every reader of a draft so far either wrote it or is the user, and a child is
written in the conversation that wrote its parent, holding its parent's framing.
The cold read hands the draft to a reader who holds only the page and the words
the user opened the tree with, so a premise that went soft above reaches the
user's approval with an outside objection beside it. Each read costs about 60k
tokens, measured twice, and a descent pays it at every level.

**It runs once per draft**, before the first step 6 message. A rewrite from the
user's feedback does not run it again; the rewrite keeps `## Cold read` as it
stands.

## The root's request

The reader is handed what the user asked for at the top of this tree, verbatim.

- **For a root**, it is this draft's own `## Request`.
- **For any other draft**, walk up from the parent step 1 placed it under; this
  draft has no record yet. Run, from the target repository, with the id pasted:

  ```bash
  memory state --id <objective-id> --all
  ```

  Read the entry under `objectives` whose `id` is the one you passed. A `parent`
  field names the next one up: run the command again with that id. The entry
  with no `parent` is the root. Find its draft with
  `references/procedures/finding-a-draft.md`, with `<file>` =
  `draft-objective.md`, `<slug>` = that entry's `slug` and `<root>` = its `root`,
  and lift its `## Request` verbatim.
- **When the root draft has no `## Request`**, or there is no root draft, the
  root objective record's body is the request:

  ```bash
  memory query --id <root-objective-id> --fields body
  ```

## Launching the reader

Launch the `goldfish` role: `ai-kit:goldfish` in Claude Code, `ai-kit-goldfish`
in Codex, and otherwise [the host runtime](runtime.md)'s fallback, passing the
body of `agents/goldfish.md` to a fresh subagent. Hand it exactly this:

```
draft_path: <absolute path to the draft just written>
root_request: <the root's request, verbatim>
repo_root: <absolute path>
```

It is never handed the conversation, a summary of it, the parent's draft,
`explore`'s findings beyond what the draft itself carries, or an earlier cold
read's objections. Each of those is the authoring context, and the reader exists
because it does not have it.

**On a host that cannot launch a fresh subagent**, write under `## Cold read`
that no cold read ran and why, in one line, and go on to step 6. Never run it in
this context: a cold read by the thread that wrote the draft is the bias it was
meant to catch, with a section heading over it.

## Writing `## Cold read`

Add `## Cold read` as the draft's last section. Under it goes the reader's answer
verbatim — paraphrase, numbered objections, verdict — with one response line
under each objection:

```markdown
## Cold read
**Paraphrase** — <as the reader wrote it>

1. **major** — <section or criterion> — <the objection, as the reader wrote it>
   Evidence: <as the reader wrote it>
   Response: accepted — <what changed, naming the section or criterion>
2. **minor** — <section or criterion> — <the objection, as the reader wrote it>
   Evidence: <as the reader wrote it>
   Response: contested — <a quote or `path:line` the reader could have read>

**Verdict** — <as the reader wrote it>
```

- **`accepted`** means the draft already changed to answer it. Rewrite the whole
  file, under step 6's rule, never a patch in place.
- **`contested`** needs evidence the reader could have read: a quote from the
  draft or the root's request, or a `path:line` in the repository. "Intentional",
  "we decided this" and anything said only in the conversation are not evidence;
  they are what the reader was kept from.
- **A comprehension gap** — a section the reader could not paraphrase — is never
  contested. The text is fixed and the response is `accepted`.

"No objection of substance" goes in as the reader wrote it, with no response
line.

## What it does not do

**It blocks nothing.** Even a `blocker` saying the premise does not serve the
request goes to the user in step 6's message, with its response, and the user
decides. Do not withhold the message, rewrite the objective around the objection
unasked, or drop one from the section.

**An objection still unresolved at approval becomes a record.** One the user
approved without settling, accepted by neither the draft nor the user, goes into
step 7's `records.jsonl` as an `open-question` line, with its `derives_from`
edge to the objective: the objection as its title, the reader's evidence and the
author's response in its body. `work`'s step 1 then shows it again.
