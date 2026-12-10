---
name: ask
description: "Answer a question about how a repository works from its code and memory log, every claim cited; read-only, also for another repository. Use when somebody wants to understand something rather than change it: how it works, where it happens, who calls it, why it is built this way, what was decided or what went wrong. Triggers on: 'cómo funciona esto', 'explicame este repo', 'dónde está X', 'quién llama a esto', 'por qué está hecho así', 'qué se decidió sobre X', 'qué salió mal con X', 'hay algo escrito sobre esto', 'cómo se hace X acá', 'how does this work', 'walk me through X', 'where does this happen', 'who calls this', 'why is it built this way', 'what was decided about X', 'what went wrong with X'."
---

# ask

Read [the host runtime](references/runtime.md) first for tool invocation,
delegation, repository paths and the memory prerequisite.

Answer one question about a repository, from the two places an answer can honestly
come from, and cite every sentence.

There are exactly two. **Mechanism** — what the code does, where, in what order,
called by whom — can be read off the code at the moment of asking, and reading it
again is the only way to be sure it is still true. **Rationale** — why it is like
this, what was decided and what it displaced, what went wrong once, what somebody
decided not to fix — is a question the code cannot be asked at all; that is what
the memory log is for.

Most real questions are both halves at once, so this skill answers both, in one
narrative, and marks where each sentence came from by the shape of its citation
rather than by putting them in separate lists.

The answer is **ephemeral by default**: nothing is written, because prose nobody
rechecked is prose of unknown truth. When the person asking says an answer is
worth keeping, its *code* claims are written to the log with the anchors they were
read off, so the next ask over the same ground starts with `memory anchors` saying
which of them still point at the code they were taken from, and only the ones that
moved get explored again.

Nothing here runs on its own. No step of `plan`, `work` or `debug` calls this
skill; a human invokes it, and it answers and stops.

## Hard rules

1. **Read-only over the repository it is pointed at.** Not code, not tests, not a
   file written "just to check something". The single exception is that
   repository's memory log, written only under rule 5 and only through the
   `memory` CLI. Anything you need to write for yourself goes to scratch outside
   the target repo.
2. **Every claim carries a citation, and no claim is uncited.** A code claim
   names at least one `path:line`; a log claim names the record's id **and that
   record's date**; a claim read from sentrii names `sentrii:<id>` **and that
   record's `recorded_at` date**. In one narrative the date is the only thing
   telling "the code says this today" from "somebody decided this fourteen months
   ago".
3. **A sentence you cannot cite does not go in the answer.** Not softened with
   "probably", not folded into a summary. It goes in the honest list of what you
   could not establish, which is worth more than a confident hole.
4. **When the log holds nothing on the subject, say so.** Never fill a *why* from
   the code: the code's current shape narrated as if somebody had chosen it is
   indistinguishable, to the reader, from a decision that was actually recorded.
   "El log no tiene nada sobre esto" is a complete answer to the rationale half.
5. **Nothing is written unless the person asking asks for it**, in that
   conversation, in words. Not because the claim looks durable, not because the
   answer took a while to produce. And when they do ask: **only code claims are
   written**, since a log claim written again stores one fact twice under two ids
   with nothing saying which copy is authoritative. The one other record is an
   `adjustment`: when they ask for a change, or say the *why* should be
   revisited, and ask for that to be kept, it is written once, by step 8 — and
   when they do not ask for it to be kept, nothing is.
6. **Every claim this skill writes carries at least one `--anchor`.** The CLI
   does not enforce it — `memory kinds` reports `anchored_kinds` as `gotcha`
   alone, and requiring the anchor would take a schema version bump that condemns
   every `review-finding` already on disk — so nobody should assume the CLI is
   guarding this. A claim you cannot anchor is a claim that stays in the chat.
7. **Never write a `gotcha`.** A `gotcha` exists *because the code cannot be asked
   the question* (`tools/memory/README.md:94-104`), which is exactly the opposite
   of a claim read off the code. `gotcha` is a **read** surface for this skill and
   never a write one.
8. **The revalidation check runs before any exploration, never after.** Step 2's
   pair decides what does not need exploring, so it has to run while its answer
   can still cancel work. Step 6 runs `anchors` again after the write, a
   different call with a different job: confirming what landed.
9. **There are exactly three verdicts — `still_holds`, `changed`,
   `could_not_check` — and this skill invents no fourth.** They are the three
   `agents/explore.md` states for a revalidated finding, which is what lets the
   CLI's output be handed straight into `explore`'s contract. A claim whose lines
   moved is `still_holds` reporting the line it sits at now; "moved" is not a
   verdict.
10. **A `changed` verdict is presented as suspect and never repeated as true.**
    A hash can tell neither that the claim is false nor that it is true. Name the
    anchor that moved, and re-explore that claim.
11. **A diagram is ephemeral.** Where a picture genuinely helps, it is offered in
    the chat as mermaid and it is written nowhere: not into a record body, not
    into a file in the target repo, not into a scratch file that anyone would
    then be tempted to commit.
12. **This skill never checks whether a memory log exists, never runs `init`, and
    never asks permission to create one.** Any `memory` command that resolves a
    location creates it where it lands, at exit 0 and silently — a `query` as much
    as an `add` (`tools/memory/internal/memory/store.go:40`) — so the first read
    leaves `<target>/.ai-kit/` behind, its `.gitignore` of `*` keeping it out of
    `git status`. That cost is accepted: the request to persist is the consent for
    what gets *written*, and a question about an invisible directory is ceremony
    charged to the user.
13. **It answers and stops.** No objective, no criteria, no fix, no invocation of
    `plan`, `work` or `debug`. When the answer turns up work worth doing, name it
    in one line and leave the next move to the user. A change the person asks for
    is kept as an `adjustment` when they ask for it to be kept, step 8; that is a
    record of their request, not a plan for it.
14. **Conversation in the user's language; everything written to disk in
    English** — except the person's own words in an `adjustment`, quoted exactly
    as they said them.

## The memory log

Read `references/procedures/the-memory-log.md` before the first `memory`
command: the log, its twelve commands, what `memory kinds` alone reports, and how
`--dir` reaches another repository's log, which is how a question about one
repository gets answered with what was settled in another.

### The one directory that decides everything: the target repository

This skill can be pointed at a repository other than the one it is running in,
and when it is, **the log it reads and writes is the target repository's log** —
not the log of the repo this session started in. A claim about how some code works
belongs next to that code; filed anywhere else nobody will ever query for it.

So settle the target once, at step 1, as an absolute path, the way
`references/procedures/resolving-the-target-repository.md` says: the bare
`git -C … rev-parse --show-toplevel`, the stop on empty output, the `--dir` and
`--repo-root` pair on every command that accepts each, and the `bad_scope` stop.
**No block in this skill captures one command's output for a later command**, by
`references/procedures/shell-discipline.md`; step 7's pair, where a write and
the edge that qualifies it are two runs, is where that matters most.

When the derivation prints nothing, say so and ask, rather than proceeding:

> No puedo resolver el repo desde `<the path>` — o no existe, o no está dentro de
> un repositorio git. Decime la ruta absoluta del repo sobre el que querés la
> respuesta y sigo desde ahí.

Then take the answer, confirm the path printed, and use it.

`<target-repo>` in the commands below is the placeholder for that path — the same
notation as `<area>` and `<path-prefix>` — substituted literally into every
command. Leave its brackets unquoted, including when it looks inconsistent beside
the quoted `git -C` line.

`count: 0` cannot distinguish *nobody wrote anything about this* from *nothing was
ever written here at all*. Never report the second: what you know is that the
query came back empty, and that is what to say.

### What this skill writes, and under what

```
--plan repo-questions   --kind review-finding   --anchor <path>:<first>-<last>
```

`--plan repo-questions` is **fixed**, and it is not whatever objective tree is in
flight: a claim about how the code works belongs to no objective and outlives
every one of them.

`--kind review-finding` is the existing kind, reused deliberately rather than
adding one for a single writer. These records share a kind with the findings
`review` produces, so a query that omits `--plan` mixes them: always pass
`--plan repo-questions` on both the read and the write.

The one other record this skill writes is an `adjustment`, by step 8 and only on
its trigger. It is the person's request, not a claim about the code, so it does
not go under `repo-questions`: it goes under the plan of the objective it touches,
or under none.

## Steps

### 1 — Settle the question, the repository, and what the question is actually asking for

Derive the target path first, by the section above, and keep it where you can read
it — everything downstream depends on it.

Then read the question for its **halves**, because the routing is per clause and
not per question. The test: ask whether the code could be asked this at all.

- **Mechanism** — how does it work, where does it happen, what calls what, in what
  order, where does this value come from. A carrier can be named: a file, a
  function, a line. It goes to the code, through `explore`, in step 4.
- **Rationale** — *why* is it like this, *what was decided* and what did it
  displace, *what went wrong*, *what to do* about this surface. No carrier exists.
  It goes to the log, in step 3.

Say back in one line what you understood the question to be and which halves you
read in it, then go — this is a readback, not an interview. A question that is
genuinely ambiguous about *which repository* or *which of two surfaces* is worth
one `AskUserQuestion`; anything else you are about to find out yourself.

A question with no mechanism half at all — "why did we choose X" — does not get
one added for symmetry. It is answered from the log, and step 4 does not run.

### 2 — Check what is already answered, before exploring anything

Anything persisted from an earlier ask over this ground is either still true or
worth knowing about, and finding out costs one Go process and no tokens. It runs
before `explore`, by hard rule 8.

```bash
memory query   --dir <target-repo> --plan repo-questions --kind review-finding --about <area> --current
memory anchors --dir <target-repo> --repo-root <target-repo> --plan repo-questions --kind review-finding --about <area> --current
```

**The two lines carry the same filter.** A query narrower than the check verdicts
records nobody loaded; a check narrower than the query loads records nobody
verified. Change one line's filter and change the other with it.

You need both: `query` returns the record whole — the title, the body and the `at`
date that rule 2 makes you cite — and `anchors` returns the verdict and the anchor
it checked, with no date and no body.

Claims are written in step 6 tagged with both the area and the path prefix, so read
here with the path prefix of the surface the question touches (a tag ending in `/`
matches by path prefix). When you cannot guess the tagging, drop `--about` from
**both** lines and let `--plan repo-questions` bound them. If the query then
withholds its records above the count threshold, **narrow it** rather than raising
the threshold: a withheld query leaves you holding verdicts for records you cannot
read.

`--current` drops what something else supersedes, so a claim step 7 replaced stops
being checked the moment its replacement exists.

Then partition what came back, by verdict:

- **`still_holds`** — reuse the claim exactly as it is, and cite it with the `at`
  date from the query, not with today's. Nothing re-explores it and nothing
  rewrites it. An anchor whose `found_at` differs from its stored `line` is text
  that moved; that is `still_holds`, and what you cite is the line in `found_at`.
- **`changed`** — the cited lines were rewritten. This claim goes to `explore` in
  step 4 as a prior finding, and until something settles it, it is suspect: name it
  with the anchor that moved and never state it as true. A pure reformat lands here
  too — nothing is normalized before hashing — and the check cannot tell a reformat
  from a rewrite, so neither can you without looking.
- **`could_not_check`** — the file is gone, or the anchor cannot be resolved. Same
  weight as `changed`, never rounded up to `still_holds`: an unchecked claim
  reported as a confirmed one makes the whole record worthless.

Read `matched` and `checked` side by side before you say anything about coverage:
`checked` counts only the records that carried an anchor at all.

Say in one line what this pair returned, including nothing: a filter that ran and
found nothing is different from a step that was skipped.

### 3 — Ask the log for what the code cannot be asked

Choose the kinds per question. **There is deliberately no fixed set**: a fixed one
is either too wide, noise the user pays for, or too narrow, quietly missing the one
record that answers the question. Kinds worth weighing:

- **`adr`** — a decision with consequences that outlive the objective that made
  it. First stop for "why is it built this way".
- **`decision`** — a choice taken, with what it displaced. That displacement is
  usually the real answer to "why not X".
- **`gotcha`** — a constraint the code obeys without stating it. The
  highest-value record in the log for a *why*, and by rule 7 read-only here.
- **`postmortem`** — a lesson that generalized past the bug it came from. First
  stop for "what went wrong".
- **`wont-fix`** — a risk somebody looked at and decided not to cover. The answer
  to "why doesn't this handle X" is often here and nowhere else.
- **`dead-end`** — an approach tried and abandoned. The answer to "why don't we
  just…".
- **`hypothesis`** — what a `debug` investigation tested and its verdict. A
  rejected one is a branch somebody already walked.
- **`open-question`** and **`assumption`** — what is knowingly unsettled on this
  surface. Worth consulting whenever the question is *what to do*.

```bash
memory query  --dir <target-repo> --kind <the kinds you chose> --about <area> --current
memory search --dir <target-repo> "<a distinctive phrase from the question>"
```

**No `--plan` on these**: rationale about a surface may have been written under
any objective tree, and an ADR outlives the objective that wrote it.
`--plan repo-questions` bounds step 2's pair, which is this skill's own writing,
and nothing else.

When one of these reads comes back `truncated: true`, read
[a withheld rationale read](references/withheld-rationale-read.md) now: narrow
rather than raise the threshold, and the catalogue read for the one case where
narrowing would lose the answer.

`search` is the fallback when `--about` tagging does not line up with how you would
name the surface. Reach for it before concluding the log is empty, because a tag
you guessed wrong and an absence look identical.

Then **say which kinds you consulted**, in the answer, whatever they returned.
"consulté `adr`, `decision` y `gotcha` sobre esta superficie y no hay nada" is a
finding the reader can act on; silence leaves them unable to tell a gap in the log
from a step you skipped.

Keep each record's **id and `at` date** with its content from the moment you read
it: reconstructing either at write-up time is how a citation ends up pointing at
the wrong record. Going back when you *do* have the id is one process, and only the
records you name:

```bash
memory query --dir <target-repo> --id <id>,<id> --fields id,kind,title,at,body
```

`--id` takes a comma-separated list, which is how a catalogue read becomes an
answer: name the few records that bear on the question and read those whole.
**No `--body-lines` on this one.** It defaults to the whole body; three lines of an
ADR are its opening and not its argument, and rule 3 does not let you cite what you
did not read.

`state --id` is the one that does not generalize — it answers for objectives alone,
and pointed at any other record it refuses with `unknown_objective`.

`--id` does not escape the query's own bounds. A record written under a different
objective tree comes back `count: 0` with that id under `not_found` whenever a
`--plan` is in force, and `--plan` falls back to `AI_KIT_PLAN` from the environment,
which no value of the flag clears. So `not_found` says *not under this query's
bounds* and never *no such record*: step 3's reads carry no `--plan` for that
reason, and an environment that sets one is the thing to check before concluding a
record is gone.

The id travels in this thread and is **pasted** into the next command, the way
every id in this file is. Nothing here captures one command's output into another.

A trii repository keeps part of its rationale in sentrii. Ask it here, in this
thread, with the log's questions, since step 4 does not always run: follow
`references/procedures/reading-sentrii.md`, with `<repo_root>` = `<target-repo>`.
Pick the records that bear on the question, cite each as `sentrii:<id>` with its
`recorded_at` date, the third form rule 2 accepts, and name sentrii among what you
consulted, whatever it returned.

### 4 — Ask the code, through `explore`

Delegate the reading: this thread's job is the narrative, and twenty files read
here is context spent where the answer needed three.

```
topic: <the mechanism half, as one question>
repo_root: <target-repo, absolute>
scope: code
paths_hint: <what step 2 and step 3 already pointed at — the anchors of reused claims, the paths named in records>
prior_findings: <only the step 2 claims whose verdict was `changed` or `could_not_check`, each with its claim and its evidence intact>
```

`prior_findings` carries **only** the claims that failed their check: handing it a
`still_holds` claim pays a subagent for what a hash already settled. It comes back
in `revalidated`, one of the three verdicts per claim, alongside the subagent's own
`findings` and `gaps`.

**When step 2 answered the mechanism half completely and every verdict was
`still_holds`, `explore` does not run at all.** Say so in one line in the answer:
the claims were established on `<date>`, their anchors still hold today, and
nothing needed re-reading.

Keep the `findings` with their `path:line` evidence exactly as returned: those
anchors are the citations rule 2 requires and the anchors step 6 would write.

Its `gaps` go into the answer as gaps, never rounded into a confident sentence. A
second, narrower `explore` is cheaper than widening the first one's budget when the
first lands you at a boundary you did not know existed.

### 5 — Write one answer, and cite every sentence in it

One narrative, ordered by the question rather than by where the material came from.
Not a "from the code" section and a "from the log" section: the reason the
mechanism is what it is usually belongs in the same paragraph as the mechanism.

The citation is what carries the origin, and its shape is the whole distinction:

- Code: `` `pkg/auth/token.go:88-94` `` — at least one per claim, and the range is
  the lines the claim actually rests on.
- Log: `` `01KZ… (2026-03-14)` `` — the record id and that record's `at` date.
- Sentrii: `` `sentrii:01KZ… (2026-03-14)` `` — the record id and that record's
  `recorded_at` date.
- A claim reused from step 2: its `path:line` **and** the date it was established,
  said as what it is — established then, anchor checked today.
- A claim whose anchor came back `changed` and which nothing settled: named as
  suspect, with the anchor that moved, in the sentence itself.

Close the answer with what it does not cover: the `gaps` `explore` returned, the
kinds you consulted that came back empty, and anything the question asked that
neither surface could answer. That paragraph is the part a reader would otherwise
discover by acting on a hole.

**A mermaid diagram is offered when the answer's structure is a graph**: more than
two components, with the edges between them carrying meaning the prose is reduced
to enumerating — "A calls B and C, B and D both write to E". A linear sequence, a
list, or a claim about one file does not earn one. Every node in it corresponds to
something the answer cites, and by rule 11 it is written nowhere.

Then stop. If the answer surfaced work worth doing — a bug, a contradiction between
the log and the code, a decision nobody recorded — say it in one line and leave the
next move to the user. Turning an answer into an objective is `plan`'s job, invoked
by them. A change they ask for in reply is step 8's, and only when they ask for it
to be kept.

### 6 — Persist, only if asked, and only the code claims

The trigger is the person asking saying this answer is worth keeping. Nothing else
is a trigger: not the claim looking durable, not the exploration having been
expensive, not a helpful offer of your own that they said "sí" to in passing.

When they have said it, read
[persisting the code claims](references/persisting-claims.md) now: one record per
code claim and every code claim, then the `anchors` run that reconciles what
landed against the answer's count.

### 7 — When a repeat ask revises a claim

**A repeat ask over ground where every verdict came back `still_holds` writes
nothing at all.** The records already describe the code; appending a copy to carry
today's date would spend a record to say that nothing changed, and it would leave
two ids for one fact — the same failure rule 5 avoids on the log-derived side.

The one case that writes is a claim whose anchor came back `changed`, which step 4
re-explored, and whose revision the user confirms: read
[revising a claim](references/revising-a-claim.md) now. Without their
confirmation nothing is written.

### 8 — When the person asks for a change, and asks to keep it

Two things have to be said, both in words, in this conversation: that something
should work otherwise, or that the *why* behind it should be revisited — "esto no
debería bloquear", "habría que revisar por qué se hizo así" — and that it should
be kept — "anotalo", "dejalo registrado". The first without the second writes
nothing: name the change in one line, as rule 13 says, and stop. The second
without the first is step 6's, for code claims.

Both said, read [keeping an adjustment](references/keeping-an-adjustment.md) now:
it writes one `adjustment`, and nothing else for it.

## Key principles

- **The citation is the claim.** Uncited prose is prose of unknown truth.
- **The code is asked for mechanism; the log for everything the code cannot be
  asked.** A *why* answered from the code is a guess wearing a citation.
- **An empty log is an answer.** Say the kinds you consulted came back empty.
- **Ephemeral by default.** Only claims somebody asked to keep are stored.
- **A stored claim is a checkable claim or it is not stored.** The anchor makes a
  stale answer say so.
- **The revalidation check runs before the exploring.** Step 6's confirming run is
  a different call.
- **`changed` means suspect, never false and never true.** A human decides.
- **This repository is read, not touched.** Only its log, only on request, only
  through the CLI.
