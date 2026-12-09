---
name: work
description: "Execute one objective end to end: implement it against its frozen acceptance criteria, verify it in fresh subagents that did not write the code, record what was learned and decide what comes next. Use when an objective is already recorded and the user wants to move it forward, or at the start of a fresh session on work already planned. Not for authoring: with no objective yet, one too big for a session, or work nobody has framed, it hands off to `plan` and comes back. Triggers on: 'sigamos', 'continuemos', 'seguí con el plan', 'arrancá', 'dale', 'implementá la siguiente parte', 'retomemos', 'terminá lo que quedó', 'continue where we left off', 'what's next'."
---

# work

Read [the host runtime](references/runtime.md) first for tool invocation,
delegation, repository paths and the memory prerequisite.

One turn of the loop: pick the objective this turn executes, build it, check it
honestly, learn from it, decide what is next.

You are the orchestrator. You hold the objective, you talk to the user, and you
delegate the actual work. You do not write production code and you do not
verify your own criteria — you ran the work and own the outcome, which is
exactly why you are the wrong one to judge whether they were met.

Objectives nest. The one this turn runs against — the **executable objective** —
is the one whose own criteria carry a required fidelity, whatever sits underneath
it, because depth suggests and does not decide. Opening a more specific objective
underneath is an ordinary move that costs one record and one edge and leaves the
parent standing; writing it is `plan`'s job, so here you notice the objective in
front of you is not the one to run and invoke `plan` for the one that is.

## Hard rules

1. **The objective is loaded first and stays loaded.** Every objective answers
   "how does this move the one it derives from" — a root objective answers to
   the request that opened it — and one that cannot answer it should not run.
2. **Never write production code in this thread.** That is the job of the parts
   step 5 launches — the `implement` subagent, or Codex where that step says so.
   Reading a few files to check drift or spot-check a claim is fine; editing
   project source is not.
3. **The user approves the executable objective before anything is built.** Hard
   stop, every time. Silence is not approval.
4. **Acceptance criteria are frozen at approval.** Nothing downstream may add,
   soften or reinterpret them. A condition discovered later is an
   `open-question` for the user, never a criterion the system grades itself
   against. **The user may drop one outright, in words, and that is the only
   exception** — steps 4 and 8 say how. A criterion that is gone grades nothing,
   where one made easier is graded against a lower bar and reports green.
5. **Verification runs in a different subagent than implementation**, with
   fresh context.
6. **State changes go through the `memory` CLI, and at the close it is the
   `record` subagent that runs it.** Never hand-edit the log. A state is an
   appended edge pointing at the record that justifies it, so nothing written is
   ever rewritten. This thread writes the freeze at step 4 and the blocker at
   step 5; the subagent writes everything the close records, and this thread
   reads the log back to confirm it landed.
7. **Conversation in the user's language; everything written to disk in
   English.** One thing crosses that line on purpose: step 4's gate message shows
   the draft's text as it stands, because a translation would be a second text
   beside the one `verify` grades.

## The memory log

Read `references/procedures/the-memory-log.md`: the twelve commands, what
`memory kinds` alone reports, narrowing a withheld query rather than raising the
limit, and `--dir` for another repository's log. Reading a lot of history is a job
for a subagent, not for this context.

Reach for `--dir` when the surface this turn touches lives in more than one
repository — an `adr` written next door binds this change as much as a local one
— and put `--repo-root` beside `--dir` on `anchors`, so the check reads the cited
lines out of that working tree.

## Steps

### 1 — Resolve which objective you are on, load only the history that bears on this turn, and put it on the table

```bash
memory query --plan <tree-slug> --kind objective --current
memory state
memory query --plan <tree-slug> --kind open-question,assumption,adjustment --current
```

Those three start the turn, bounded by the tree's shape rather than its age. The
gotcha block below is the rest of the start-up read, every turn, because a
constraint nobody loaded is a constraint this turn breaks. Nothing else runs
unasked.

Pull anything else on demand and by area — `--about <area>` for the surface this
turn will touch, `--kind wont-fix` before proposing work someone already decided
was not worth doing, `--kind adr` for that surface before building on it, because
an ADR written elsewhere can still bind what this turn changes.

#### Read what this tree already owes, before anything gets chosen

`memory state` above reports every objective's `state`: `verified` waits on
something the user owes — a `you-run` check nobody ran, a landing that has not
happened — and `blocked` on a real question or an external wall. What each waits
on is the record its edge points at:

```bash
memory state --text
```

That prints one block per root objective, over every log in the store: an `owe:`
line with the `owed` record's title for each `verified` objective, and a
`blocked: <kind>: <title>` line for each blocked one — on the root's own line when
the root waits, as a `- ` item under it for any objective below. The `owe:` lines
are the ledger for the debt step 9 writes; reading them here is what gets it paid.

**Name every `verified` and every blocked objective in this tree before step 2
chooses anything**, one line each: what a `verified` one owes, what a blocked one
waits on. A `verified` one has three answers: it ran or landed and held, and it
closes `met` this turn, before a new one starts; it failed, and that is a fix; or
it is not going to happen, and that is a `wont-fix` in their words, then the close.

That `met` goes through `inbox`'s close, which quotes the user in a `decision`
that answers the `owed` record, writes the `met` on a later line and runs the walk
`record` runs to the ancestor that lands — never a raw `memory link`, which leaves
the `owed` record unanswered, a root included.

> Antes de elegir: `<title>` quedó verificado esperando `<lo que falta correr o
> desplegar>`. ¿Lo corriste o lo desplegaste, falló, o no se va a hacer?

**Nothing forces them to pay it now.** "Later" leaves it `verified` and the turn
goes on; what matters is that the debt was named before the next one was taken on.
Several in one tree is a count and one line, because a sentence repeated per
objective stops being read.

#### Read the gotchas for this turn's surface, and check they still point at code

```bash
memory query   --plan <tree-slug> --kind gotcha --about <area> --current
memory anchors --plan <tree-slug> --kind gotcha --about <area> --current --verdict changed
```

A `gotcha` is a constraint the code obeys without stating it, and nothing
regenerates one, so a session that does not load them breaks them. The second
command says whether each still describes its code, with no model call.

**The two lines carry the same filter, and that identity is the point**: otherwise
the round describes two sets while reading as one. Change one line's filter and
change the other with it. **`--verdict changed` is not part of that filter**:
`matched`, `checked` and `counts` cover everything the filter admitted, and the
flag only shortens `records`, with `returned` saying by how much.

`--current` drops what something else supersedes, and **a re-anchored constraint
supersedes the record it replaces**, so a fixed citation stops coming back.
`--plan` leaves out gotchas other trees wrote about this area: name what it
dropped in one line, with its count, on the grounds stated under **Put the
carried-in questions, assumptions and adjustments in front of the user**. The same
query without `--plan` and with `--threshold 1` reports that count and withholds
the records.

`counts` says how many records took each verdict, and only `changed` comes back as
a record:

- `changed` — the cited lines were rewritten. **Put it in front of the user in
  this same round**, with the gotcha's title and its `path:line`: the rewrite
  either respected it or broke it, and only the user can say which.
- `still_holds` — `counts.still_holds` is all this round needs; `moved: true` on a
  record means the lines sit at a different number, which needs nothing.
- `could_not_check` — the file is gone or the anchor cannot be resolved. Say so
  with the same weight, because an unchecked claim is never a confirmed one.
  `counts.could_not_check` above zero is a second run of the `anchors` line with
  `--verdict could_not_check` in place of `--verdict changed`.

Never say a gotcha holds because *some* records came back `still_holds`: the count
is per record, and `checked` beside `matched` says how many carried anchors. The
check only reports. A constraint the user says still binds is re-anchored by a
**new** `gotcha`, which `implement` writes with `--anchor` in step 5, superseding
the stale one.

**Read the `current_objective` field, not just the records.** The objective query
returns it as `current_objective` and `state` as `current`: an `id`, a `title`,
and the `rule` and `why` that resolved it — `approved_for_execution` when an open
objective carries the latest freeze, `activity` when none does and this is the one
most recently touched. Name it and its rule in one line; when more than one
objective is open, offer the switch and let the user pick, and when only one is,
do not ask.

`--current` returns **every** open objective: only `met` or `cancelled` takes one
off the list — not depth, not an open child, not `separated` — and `depth` says
where an objective sits, not which to work. "Where am I" is `current_objective`
plus the user. `state` takes no `--plan` — it is ignored — because parent,
children and the current objective are properties of the log. Several roots in
one log are normal: nothing requires an objective to have a parent.

`--plan` names the **objective tree** — every record's `origin.plan` — not the
drafts directory, and the two drift. `count: 0` with `current_objective` carrying
`outside_filter: true` means the slug is wrong, not an empty log: take the slug
from the objective's own record. Old logs also hold `unit` records; nothing asks
for them, so their absence is history.

Then look at reality: `git log --oneline -15` and the state of the files the
objective's orientation named. **The objective was written at a point in time and
the repo has moved.** Surface anything it assumed that is no longer true now,
before choosing what to build on it.

#### Put the carried-in questions, assumptions and adjustments in front of the user

The `open-question,assumption,adjustment` query above pulls records from earlier
turns, and loading them is not anybody reading them. Close this step by putting
them on the table in **one** round.

Filter first, in the open: a record bears on this turn when it touches the
objective about to run, or the surface it will change; the rest stays in the log.
A round that dumps every open record trains the user to skim. The test runs on
`title` and `about` only, so when the query comes back as a wall of bodies, take it
in two — titles first, the survivors read whole:

```bash
memory query --plan <tree-slug> --kind open-question,assumption,adjustment --current --fields id,kind,title,about --body-lines 0
memory query --plan <tree-slug> --id <the surviving ids, comma-separated, pasted from the answer above>
```

That pays only once the bodies outweigh the extra process; a withheld answer is
narrowed instead.

Then name what the filter dropped, in one line, with its count — a record left out
in silence is a question the user never learns existed:

> Dejé afuera seis preguntas abiertas que no tocan esta superficie; decime si
> querés verlas.

When the filter leaves nothing, there is no round, **and you say that**: "No quedó
nada abierto que toque esto" tells a filter that ran from a step that was skipped.

Then one message, with four parts:

- The assumptions as **numbered prose, one line each**: what was assumed, what it
  costs if it is wrong, and where it came from. Not a table, not record ids.
- The open adjustments as **pending requests, one line each**, in the record's
  words, unresolved. They are the user's asks, not questions to put back to
  them, and one this turn could take up may change step 2's choice.
- The open questions that have discrete answers, batched into **one**
  `AskUserQuestion` — one call for all of them, not one call each.
- An open ask for what the list is missing, and for corrections by number: an
  assumption nobody would pick out of a menu is the one this round must catch.

Where an assumption came from is a line in its body, `Provenance: <value>`:
`you chose this`, `their words` or `my call`. Show it, because it decides how hard
to push — an unexamined `my call` is the one worth arguing, and `you chose this`
needs no relitigating. With no such line the provenance is **unknown**, not
`my call`: reading the weakest value in would invent a provenance nobody stated.
Say it carries no label and let the user say which.

> Antes de elegir qué ejecutamos: esto es lo que quedó abierto de turnos
> anteriores y toca lo de este turno. Corregime cualquiera por número, y decime
> qué falta que no esté en la lista.

This happens **before step 2 chooses the objective**, because a carried-in
question can change which objective should run, and answered after the choice it
arrives too late.

**Nothing in this round gets labelled answered.** A question stays open until step
9's close settles it, however plainly the user spoke to it, and an assumption is
confirmed only by their words about it — quietly marking things resolved is how
the log stops being a true trace. One the user calls obsolete, or no longer
applying, travels to step 9 in `triage_outcome` with its id and their words; an
adjustment they speak to stays pending the same way.

**A change the user asks for is an `adjustment`, whenever in the session they ask
for it.** Something to work differently, or a "why does it work like this?" to
revisit, travels to step 9 in `triage_outcome` in their own words, with what it is
about and what resolved it when this turn did. **Pointing at an open question that
already covers the ground is not a response to it**: a question never settled a
request.

### 2 — Choose the objective this turn executes

Either the open objective you are already on, or one `plan` opens underneath it
because that one is too big for a session. Pick against what the objective
still needs, given what exists today.

You do not size or write the candidate here: the five-part sizing test runs in
`plan`, with the user. When the answer looks like "something smaller", invoke
`plan`, as step 3 says. There is no phase list to derive from, because the repo's
current state is better information than anything written weeks ago; candidate
children stay **prose** in the parent's draft until someone is about to work one.

### 3 — Confirm the objective is executable, or send it back to `plan`

Drafts live at `.ai-kit/plans/<objective-slug>/draft-objective.md`: one directory
per objective. Find this one with `references/procedures/finding-a-draft.md`,
with `<file>` = `draft-objective.md`; `<slug>` = the objective record's own `slug`
field that step 1 loaded, which `state` and `query` both report — not the
`origin.plan` that names the tree, and not one derived from the title; and
`<root>` = the `root` step 1's `memory state` printed on that objective, pasted
literally. That bare run lists only this repository's objectives; for one whose
log is elsewhere, `memory state --id <objective-id> --all` reports its `root`.

The absolute path it prints is the one the subagents downstream are handed as
`objective_draft`. **Exit 1 is the no-draft branch and exit 0 is not**, and exit 2
is not an answer about drafts at all.

`plan` wrote that file. Open it and check two things, and nothing else:

- `## Acceptance criteria` is there.
- Every criterion under it carries its own `fidelity required:` line.

Both true and the objective is executable; its criteria are the only ones this
turn runs against. Go to the gate.

Either one false — a `## Success criteria` heading, criteria with no fidelity on
them, no draft at all — and it has not been authored for execution. Do not fill it
in from here. **Invoke the `plan` skill in this same conversation**: the Skill
tool, skill `plan`, or `ai-kit:plan` where the plugin namespace is in play. Tell
it which objective you are on and what this turn needs; it sizes and places the
objective, writes the criteria with their fidelity, takes the user's corrections
in chat and records it. Then re-read the draft it wrote and come back to this
check. The same call when this turn found an objective that was not there before,
or the one you are on is plainly larger than one session — `plan` runs in this
conversation, so nobody is sent elsewhere.

Writing criteria here would hand them to the thread about to be graded on them;
rules 3 and 4 only mean something if they were approved before this thread had an
interest in the answer.

On a resumption, `## Acceptance criteria` is not edited, because it is what
`verify` grades; changing a criterion means superseding the objective. The
sections around it can be extended in place.

### 4 — Gate

**When `plan` ran in this turn, the gate already happened.** The user approved the
criteria, their fidelity and each `## Irreversible` item in `plan`'s gate minutes
ago, and showing them again teaches them to skim the one approval this loop rests
on. Say so, and go straight to the freeze:

> Los criterios que acabás de aprobar acá arriba son los que se congelan — no te
> los repito. Arranco con eso.

**When the criteria were approved in an earlier session** and nothing has frozen
them yet, this is where rule 3's hard stop happens. One message, lifted verbatim
from the draft and not summarized, with what `plan`'s approval message shows — the
premise, the level, `## Irreversible`, the Objective or Deliverable, Out of scope,
and each criterion with its fidelity — ending in:

> Esto es lo que se va a congelar. Los **criterios de aceptación** y la fidelidad
> que pide cada uno son los únicos contra los que se va a verificar después, y no
> se pueden cambiar una vez que arrancamos. Decime qué cambiarías y decime cuando
> arrancamos. Si lo que cambia es un criterio, lo pasamos de vuelta por `plan`:
> desde acá no los toco.

Stop, and wait for their words. Feedback comes in chat — one correction channel,
because two is how the file and the conversation drift apart.

When the user wants a criterion dropped, or changed, read
[dropping or changing a criterion](references/dropping-a-criterion.md) now: `work`
never authors or edits a criterion. Feedback about the rest of the draft you take
here, on step 3's terms. Either way the approval is the user's and explicit, in
`plan`'s gate or in this one.

On approval, and only on approval, freeze it — whether `plan` authored it minutes
ago or you were already on it:

```bash
memory add --plan <tree-slug> --kind decision \
  --title "Approved for execution: <short name>" \
  --body "<the acceptance criteria as approved, each with its required fidelity>

Level: <the `## Level` line from the draft>
Irreversible: <what the draft's Irreversible section declares: none, or each item as it names it>" \
  --about <areas>
```

**The level goes in this body because what was approved includes how much of the
objective it is for**: criteria read later without it read as too thin or too
much. Leave the line out when the draft has no `## Level` — a parent, or an older
draft. **What cannot be undone goes in this body because approving it is a separate
act from approving the criteria**, and the draft naming it stays editable. Write
`Irreversible: none` when the draft declares none, since a missing line looks like
a draft older than the section; leave it out only when there is no
`## Irreversible` section, as on a parent. Neither line is compared against
anything.

```bash
memory link --type approved_for_execution --from <objective-id> \
  --to <the id the add above printed, at .record.id, pasted literally>
```

`approved_for_execution` accepts a `decision` and nothing else, so what was
approved, and when, is on disk before any code is. `verify` still grades the
criteria in the draft step 3 found, handed to it as `objective_draft`; the
decision is append-only evidence of that section at approval, not a graded copy.
A second `approved_for_execution` on the same objective is a **resumption, not a
re-freeze**: changing criteria means superseding the objective.

`add` prints the whole record; the id is at `.record.id`. Check the exit code
rather than scanning the text, and paste the id: neither this pair nor step 5's
blocker pair wraps the write in `FREEZE=$(…)`, for the reasons
`references/procedures/shell-discipline.md` gives. The write and the edge are one
run each, in that order, and nothing undoes whichever already went in.

### 5 — Implement

**Before anything is launched, read `## Premise` in the draft.** Its falsifier
line says which of three states the cheapest observation against the objective is
in. What it returned when `plan` ran it, `the first cut itself` — the cut ships
and the landing collects the answer — `nobody checked`, or no `## Premise` at all:
carry on.

The one case that stops here is a falsifier this thread can run and nobody has —
seconds of looking against an hour of implementation. Run it; rule 2 allows
reading files and spot-checking a claim. If what comes back is against the
premise, **nothing gets launched**: put the premise and what you observed in front
of the user in one round and let them say whether the objective still stands.

An objective is not automatically one piece of work: one long run forgets by the
end what it decided first, and a run that owns three files finishes before it has
anything to forget. So before launching anything, split — or decide, out loud,
that there is nothing here to split.

#### Split by what the parts write, not by how big they are

A part is one part when it can be written without waiting on another part and
without opening a file another part is writing. The test is **conflict**, not
size. Name, for each candidate part, the files it will write. Then:

- **Two parts that write the same file are one part**, or one of them silently
  loses its work.
- **A part that needs another part's output is not parallel with it.** A shared
  type, a schema, an interface is a *seam*: it runs first and alone, and the rest
  fan out behind it in a second wave.
- **A part whose files you cannot name yet is not a part.** When the split depends
  on something nobody has read, launch one and keep the objective whole.

One part is a legitimate answer and often the right one: splitting work that
shares a surface costs a merge nobody asked for. Say which way it went and why, in
one line, before launching:

> Lo parto en tres: el store, el handler y los tests de contrato. No se pisan —
> ninguno abre un archivo de otro.

#### Launch the parts

Every part gets the objective and the draft in full, not just its slice — a
subagent that only knows its ticket satisfies the ticket and nothing else:

```
objective: <the parent objective's title and body, verbatim — or this one's, if it is a root>
objective_draft: <absolute path to draft-objective.md>
repo_root: <absolute path>
plan_slug: <tree-slug>
objective_id: <the executable objective's id>
constraints: <anything from memory that binds this surface — decisions, adr, wont-fix, and the gotchas step 1 loaded for this area with their anchor verdicts>
scope: <the files this part owns, and the line saying nothing outside them is its to touch — omit when the objective runs as one part>
```

`scope` is the only field that differs between parts. Every part gets the gotchas
in `constraints`, each with its verdict, because a subagent about to edit that code cannot derive them and will
otherwise undo them — and one that came back `changed` may already be broken.

**Launch every part of a wave in a single message**, because parts sent one
message at a time run one after another. A Codex part's Bash call belongs in that
message beside the subagent launches. Where there is a seam, launch it alone, wait
for it, then launch the rest together.

#### Claude Code can send a part to the optional Codex companion

`implement` is the default executor. When the orchestrator is Claude Code and a
part goes to Codex instead — the user asked for it, or a part came back `blocked`
and a different model is worth putting against that wall — read
[the Codex companion](references/codex-companion.md) now. When the orchestrator is
Codex, launch its native `ai-kit-implement` role through the host runtime; no
companion plugin is required.

#### Collect the parts into one result

`files_changed` is the union across parts, and `deviations`, `assumptions`,
`concerns` and `not_done` concatenate with each part's name attached. Steps 6 and
7 receive the union, because verification grades the objective, not a slice.

`test_run` does not merge, and **this thread does not run the suite to produce
one**: each part ran its tests while others were still writing. The whole-suite
run belongs to the one verification part step 6 gives it, on a settled worktree,
so its log dies with that part instead of sitting in this context until step 9.

If any part returns `blocked` or `partial`, stop and bring it to the user
together with the other parts' results in one round — including what the parts
that succeeded already wrote to the worktree, which is the state the repo is
actually in. Do not chain another attempt at the same wall, and do not launch a
replacement part over files a finished part already wrote.

When the wall is external — a credential, an upstream decision, someone else's
release — read [the external wall](references/external-wall.md) now: it records
the wait as an `open-question` deriving from the objective and links the objective
`blocked` to it.

### 6 — Verify

Verification runs in `verify` subagents with no memory of writing the code, split
like step 5's work on a different axis: nothing is written here, so what draws the
line is what settles a criterion.

#### Split by criteria that settle without waiting on each other

**A group of criteria is one part when it can be settled without waiting on
another part's evidence and without waiting on another part's verdict.**
Criteria that depend on each other, or are settled by reading the same thing, stay
together, or the orientation is paid twice and two verdicts can disagree. This is
**not one agent per criterion**; one part is often the right answer.

Launch the parts the way step 5's **Launch the parts** paragraph says — one
message for the wave.

Exactly one part carries `whole_change_checks`, a lone part included: the one
whose criteria depend on the suite, else the first.

```
objective_draft: <absolute path to draft-objective.md>
repo_root: <absolute path>
changed_files: <the union across every part step 5 launched>
criteria: <the criteria this part owns, quoted from the draft's `## Acceptance criteria`, minus any the user dropped — omit only when verification runs as one part and nothing was dropped>
whole_change_checks: <true, on exactly one part — omitted on the others>
plan_slug: <tree-slug>   objective_id: <the objective's id>
```

`changed_files` is the union on every part, because the file that settles a
criterion is often one it never names. **A dropped criterion is the second reason
`criteria` is not optional**: the draft is never edited, so a run grading the whole
heading would grade the dropped one `not-met`. When anything was dropped, pass
`criteria` on every part, survivors only, whether or not verification splits.

#### Collect the verification parts into one result

The per-criterion results concatenate, disjoint by construction. **The overall
verdict is recomputed here, across all of them, and never taken from whichever
part answered first**: `ready-to-close` means zero `not-met` **and zero
`handed-over`** anywhere, so one part's `ready-to-close` beside another's
`needs-rework`, or beside a handed-over criterion, is `needs-rework`. `risks`,
`assumptions` and `open_questions` concatenate with the part each came from.

**A part that comes back `blocked` makes the merged verdict `blocked`**, whatever
the others returned: it graded nothing, so its lack of `not-met` is the lack of
any verdict. Report its criteria as unverified, named and counted with the rest.
A merged `blocked` goes to the user and the turn stops there — not on to review,
triage or the close — as step 5 stops on a `blocked` part.

There is exactly one `test_run` and one `scope.outside_scope_and_unreported`,
from the part that carried `whole_change_checks`, and **the merge says which part
that was**, or the result reads as if the suite ran everywhere or nowhere. If no
part names itself the owner, raise it here as an error: the suite ran zero times
and the out-of-scope sweep never happened, so every criterion that needed one of
those runs as its evidence is unverified rather than met, however confident the
parts are.

Read the merged result against four things:

- Any criterion reported met at a **lower fidelity than the objective required**
  is not met. Treat it as unverified regardless of how confident the report
  reads.
- A `you-run` criterion never comes back `met` but `handed-over`, naming the
  script and the instructions, because `verify` cannot run what belongs to the
  person. It is counted apart from the unverified and asked about in step 8.
  **Left unresolved it keeps the objective from closing `met`**: step 9 closes it
  `verified`. A `not-met` goes to step 8's three exits, one of which closes `met`.
- Any `unverified` criterion is named to the user explicitly, with its count.
  "Ready to close, two criteria unverified" is an honest sentence; silence
  about them is not.
- Every `assumption` and `open_question` it returns is surfaced, not absorbed.

### 7 — Review

**This step launches nothing by default.** Most changes are followable from the
diff, and a user who wants one explained has `ask` or a plain question; a step
run every turn gets skimmed, and `review` pays when nobody would otherwise look.

#### Offer it in one line, only with a reason, and only after verification

The offer is one line **inside the round that already carries verification's
result**, never a round of its own, and only when you can say why *this* turn is
one where a review would pay:

- the change was split **and** either it is large or its regions are unlike
  enough that a finding crossing between them is plausible;
- a part came back `partial` or `blocked`;
- the surface is bound by a `gotcha` step 1 loaded;
- the diff is large enough that nobody is realistically going to read it.

Having been split is not a reason on its own, since nearly every objective splits.
With no reason, say nothing. Do not wait on the answer as though it were a gate:
it sits in a round the user was already going to reply to.

> Esto salió en cuatro partes y en registros bastante distintos, así que algo
> puede cruzar entre ellas: ¿le paso una review?

#### When it does run

When the user takes the offer or asks for a review, read
[when review runs](references/when-review-runs.md) now: it runs only once
verification is in and its fixes have landed, splits along step 5's parts, and
its findings go to step 8, merged into the one `review_result` step 9 receives.

### 8 — Triage, together

Put the findings, the risks, the assumptions and the unverified criteria in
front of the user in one pass, ranked by how plausible they are — and run this
step again when step 7's ordering rule sends review's findings back after a fix
landed. With no review, which is the ordinary case, the rest is enough. For each,
the options are: fix now, record for later, or **not worth it** — and when what
they want kept for later is a path tried and abandoned or a place reality
differed from the objective, say it will be a `dead-end` or a `deviation` and
carry it to step 9 as `on_demand_kinds`, because the close writes neither unless
asked.

**On a `first` cut, the risks do not get a round**: its verification is somebody
using it, and ranking hypothetical failures first is the cost the cut avoids.
Write verification's risks into the draft under `## Cut` as prose, say in one
line how many went there, and spend this round on the criteria that did not come
back met and the handover below. On an `iteration` cut the round runs as above.

**A criterion that stopped making sense is dropped here, by the user, exactly as
step 4 drops one.** For `unverified` and `untestable-as-written`, ask:

> ¿Esto lo arreglamos, o el criterio ya no tiene sentido?

**You do not decide a drop, and you do not lean on a criterion that merely came
back hard**: one this thread talked the user out of is one it graded itself
against. A `not-met` gets the question below, which keeps this drop. When the
user drops one, read
[dropping or changing a criterion](references/dropping-a-criterion.md) now.

**A `not-met` criterion has a third exit: accept it as not-met and close.** Put
each `not-met` in front of the user in one line carrying verify's `measured`, the
criterion's `Protects` line as the draft has it, and what another round would
cost, then ask, in these words:

> <el criterio> — medido: <`measured`> · protege: <la línea `Protects`> · otra
> ronda: <lo que costaría arreglarlo>
> ¿Lo arreglamos, lo aceptamos como not-met y cerramos, o el criterio ya no tiene sentido?

Recommend by the kind the draft froze, never reclassifying it: accept for a
`proxy`, fix for a `hard-limit`. **You may recommend accepting and you never
recommend a drop**: accepting leaves it `not-met` and named in the closing record,
while a drop takes it off the graded list, the move the freeze keeps from this
thread. Ask inside this round, never in one of its own.

Fixed, and the turn goes back to a fix. Accepted, and it travels to step 9 in
`triage_outcome` — the criterion quoted, its `measured` value, the user's words
— and on its account the close is `met`. Dropped, as that file says.

**A criterion that stopped making sense is dropped. A premise that stopped being
true is not a drop at all.** When what comes back says what `## Premise` rested
on is false, the objective is no longer worth finishing: quote the premise, say
what contradicted it, and if the user agrees it closes `cancelled` at step 9 with
their reason in their words — the cheapest turn this loop has.

**A comment the change added does not get ranked away.** Nothing `review` reports
blocks, so the user reading it here is the whole enforcement of the rule in
`agents/implement.md`: put each in front of them with its file and line, never in
a count. They may leave it; the objective does not close before they have seen it.

Usually no review ran, and this thread holds no diff on purpose, so fetch one here,
narrowed to the question:

```bash
git diff --unified=0 -- <the changed files>
```

`--unified=0` and the path list keep this from becoming the whole-diff read the
collect step declined. Read the added lines against rule 3 of
`agents/implement.md`, not a copy here, because a drifted copy flags the very lines
`implement` must write. An added line behind a comment marker that rule 3 does
not exempt goes in front of the user with its file; an exempted one is not
mentioned. Carry nothing else forward. A file the command prints nothing for is
one git has not been told about: its added lines are the whole file, so read it.

**A `you-run` criterion is asked about, never assumed.** When step 6 handed one
over, read [the you-run handover](references/you-run-handover.md) now: no answer
is not a pass, and the user picks one of three ways out, in words, in this round.

**The landing condition is not asked about here.** It is not a criterion, and
nobody commits, merges or deploys code this round may still change; it is step
9's. The one exception is a draft frozen before the landing left the criteria
that still carries it as a `you-run` criterion: that one is frozen, so it goes
through the handover.

Take "not worth it" seriously: a pass that keeps raising scenarios the user knows
cannot happen trains everyone to skim. A risk they call not real is a `wont-fix`,
which `record` writes at step 9, so **keep the user's own words**: their reason is
its body, and a paraphrase is worth much less to the session that finds it.
Before raising anything in a future turn, check `--kind wont-fix` for that area:
re-raising what was dismissed is the waste the record exists to prevent.

#### On the last pass, set the request beside what was delivered

Once a pass leaves nothing to fix, and before step 9, compare what this turn
delivered with what the tree was opened for — not earlier, because a pending fix
changes the answer, and not after the close, when nothing can still be aligned. It
runs whatever the cut.

Reach the tree's root objective the way `record` walks up to an ancestor. Start
from this one:

```bash
memory state --id <objective-id> --all
```

The entry's `parent` is the next objective up; no `parent` means it is the root,
and it compares against its own `## Request`. Otherwise run the same command on
the id in `parent`, until an entry comes back without one.

No entry in `objectives` and the objective under `excluded` means the walk reached
a superseded objective: the comparison does not run, and nothing stops.

Open the root objective's draft the way step 3 finds one —
`references/procedures/finding-a-draft.md`, `<file>` = `draft-objective.md` —
with `root` and `slug` out of that entry pasted in literally; `root` is the
repository's path, not the root objective.

No draft, or no `## Request`, and nothing stops. With one, say in chat what was
asked, what is left and whether this path still serves it, with the reason:

> Antes de cerrar, lo que pediste fue: <el pedido, citado de `## Request`>. De eso
> queda <lo que todavía no está entregado>. Este camino <sigue sirviendo a eso / ya
> no le sirve>, porque <la razón>.

Quote the request: a restatement is this thread's reading of it, which is what is
being tested. Delivered is what verification graded and this round left standing;
left is what of the request this close does not deliver. The root's `completion`
is as of before this close, so this branch still sits in `outstanding`.

**Then stop and wait for the reply**, or the user has nothing to judge.
**This is the thread that built the work reporting on it, so it sets the two side
by side and the user judges.** It refuses nothing, the answer goes through this
step's options, and the comparison writes no record, edge or handoff field.

### 9 — Close the objective, then look up at its parent

Hand the close to the `record` subagent. It writes every record and every edge
this close needs — including the closing `review-finding` and the state edge —
and **this thread writes none of them**: the tail of a turn that held the
objective, the diff and verification's report all session is the worst place to
compose titles and `--about` tags.

**First, the landing — checked here and only here**, because the code is now
settled. Read `## Landing condition` in the draft. Absent or `worktree`, there is
nothing to check. Above `worktree`, read [the landing](references/landing.md) now:
it goes one of two ways, and neither asks the user anything.

Before the handoff, read what this objective has left open:

```bash
memory state --id <objective-id>
```

In that entry, beside `completion`, `open_records` lists this objective's own
unsettled `open-question`, `assumption`, `adjustment` and `owed` records, with id,
kind and title; it is absent when there are none, which is a clean close.

This is the last moment the turn can still settle what it settled. Put the list
in front of the user, one line each, saying whether this turn spoke to it. Their
answer travels in `triage_outcome` in their own words with the record's id, as in
step 8, because `record` only settles what it is told about; one they call
obsolete goes the same way. **Nothing gets labelled answered here**, and
**nothing blocks on this list**: an open question is an ordinary close.

Then hand off:

```
objective_draft: <absolute path to draft-objective.md>
repo_root: <absolute path>
objective_id: <the executable objective's id>
plan_slug: <tree-slug>
verify_result: <the verify subagent's returned JSON>
review_result: <the review subagent's returned JSON — empty when step 7 did not run>
triage_outcome: <per finding: fix now / record for later / not worth it, with the user's own words on anything they called not worth fixing and on how any you-run criterion went — said as unanswered when they did not answer; each criterion the user dropped, quoted from the draft, with their reason in their own words; each criterion the user accepted as not-met, quoted from the draft, with verify's `measured` and their own words; each open record above that this turn settled, with its id and what settled it; each open record the user called obsolete or no longer applying, with its id and their words; each change the user asked for this session, or why-it-works-this-way they want revisited, in their own words, with what it is about and what resolved it when this turn did; when the close is blocked on an open-question already on disk — the one step 5 wrote or a carried-in one — its id; and, when this step performed the landing, what it ran and what came back>
closing_state: <met | verified | blocked | cancelled | separated>
confirmed_hypothesis:
on_demand_kinds:
existing_closing_record:
missing:
```

Pass pointers, not prose: there is no field for a summary of the turn, because
that synthesis is the expensive thing being moved. `review_result` is empty on
every turn step 7 did not run; pass it empty with no note, which would read as a
result.

`confirmed_hypothesis` is filled **only** when this objective came out of a
`debug` investigation; then read
[the debug hypothesis](references/debug-hypothesis.md) now. Leave it blank on
every other objective, never with a note that `debug` did not run.

The last four carry **nothing after the colon on purpose**, and copying them
exactly like that is correct: `on_demand_kinds` is empty unless step 8 produced
one, and `existing_closing_record` and `missing` belong to the relaunch. The subagent branches on whether they are
empty, so a description put where a value goes reads to it as a value.

`deviation` and `dead-end` are **on demand**: name one in `on_demand_kinds` when
the user asks, and nothing at the close prompts for them. Whether a lesson earns
a `postmortem` is the subagent's call; one per fix is a folder nobody wants.

Closing is an edge, never an edit, and the state is yours to decide with the user
and the subagent's to write, through `closing_state`: `met` counts toward the
parent; an objective that is not going to happen closes `cancelled`, and one whose
work continues outside this parent `separated`, neither counting toward the
parent. A turn whose verification came back `blocked` never gets here — that
verdict is not the `blocked` state step 5 writes for an external wall.

**`met` is unavailable while anything this objective still owes is unrun**: a
criterion still `handed-over` after step 8, or a `## Landing condition` above
`worktree` that has not happened. Either, and nothing else between the close and
`met`, and `closing_state` is `verified`. It is `blocked` only when an open
question stops the work at this close, never for a landing or an unreported
handover. When the close is `verified` or `blocked`, read
[the verified or blocked close](references/closing-verified-or-blocked.md) now.
**A criterion the user accepted as not-met in step 8 does not take `met` away**:
it ran, it failed, and the user chose to close on it.

#### Confirm the close landed, do not trust the report

```bash
memory state --id <objective-id>
```

Read the objective's `state` out of what comes back, not out of the subagent's
report: a `link` refused inside a subagent still printed JSON and exited, so
"closed" in a report is a claim and this is the evidence.

- It reads the state you asked for — `met`, `verified`, `blocked`, `cancelled`
  or `separated` — and the close landed; `verified` is open on purpose, waiting
  on its `owed` record. Before step 10, give the user the subagent's `failures`
  and `not_recorded` in one line, because a landed state edge does not say
  everything agreed got written. Anything the user triaged **record for later**
  that comes back in `not_recorded` is a disagreement to put to them, not the
  subagent's call. Nothing in either list and one line says so.
- It still reads `approved_for_execution`, or anything else from before the
  close — including `blocked` or `verified` when that is not the state you asked
  for: **the close did not land**, whatever the report said. Read
  [relaunching a failed close](references/relaunching-a-failed-close.md) now; do
  not report the objective closed or move to step 10 as though it were.

**The same output also says what stayed open, and that gets said in words.** Read
`open_records` again, out of this output: what the turn settled is gone, and what
`record` just wrote for this close, any `owed` included, is on it. Tell the user
how many and each one's title on a line, read off the log rather than inferred
from the subagent's account. A record still listed that the user believes this
turn settled is worth saying now, while that conversation is in the room. It
refuses nothing.

Then, before anything else is chosen, look up at the parent:

```bash
memory state --id <parent-objective-id>
```

Report two things, in this order: the **parent's success criteria**, from its
record body, then its completion buckets exactly as returned — `counted_done`,
`not_counted`, `outstanding` — because a closed child is only worth something as a
step toward the objective above it. Do not tidy them. `state` also returns
`blocked_by_open_child`, and a child off that list can still sit in
`outstanding`: show both and ask the user, because that is a real question about
what counts as done.

**An ancestor this close left waiting on its landing gets one line of its own.**
After any close but `verified` or `blocked`, a `verified` edge in `record`'s
`edges` whose `from` is not this objective names it: then read
[the verified or blocked close](references/closing-verified-or-blocked.md) now,
at its section on that ancestor.

A root has no parent: point `--id` at the objective you just closed and report its
own tally, so the turn still ends on what is left.

Then `memory validate` to confirm the log is still sound.

### 10 — Decide what comes next

Say, in a few lines: what the objective above still needs, and what the obvious
next objective under it looks like. Then ask whether to keep going here or stop.

Keep going when the context has room and the next one is small; stop when it is
filling, because a session past that point forgets the objective.

Work discovered mid-flight that is larger than this objective assumed does not
evaporate. When somebody will pick it up, open it through `plan` — in this session
if there is context left, otherwise named in the handoff prompt below; when nobody
will soon, leave it as prose in the parent's draft, because a record is for work
someone will do.

When stopping, hand over a prompt the user can paste into a fresh session:

```
Continuá el árbol `<tree-slug>` en <repo>. Corré el skill `work`: estábamos en
`<objective title>`; lo último que cerró fue `<name>`; lo que sigue es <one line>.
```

If the parent's success criteria are all met — the tally in step 9 is what tells
you — say so plainly and offer the promotion pass: which decisions, ADRs and
postmortems are worth lifting out of this repo's log to the user level, where
they outlive it (`memory promote --ids ... --to user`). That choice is the
user's — suggest candidates, do not promote on your own.

## Key principles

- **The objective above is the thing being served**; the one you execute is a means.
- **Opening a child is not abandoning the parent**, which makes "bigger than one session" cheap to find.
- **Nothing is rewritten to change state**: every transition is an appended edge, so the log stays a true trace.
- **Criteria are frozen before there is any incentive to move them**, the defense against grading your own work.
- **Required fidelity is agreed up front**: a mock is not a passing check, and `you-run` comes back handed over.
- **An unrun check holds the objective open**: it closes `verified`, never `met` or `blocked`, because a fidelity nobody pays is approval without evidence.
- **Parts are drawn by what would collide, not by size**: three axes, one rule.
- **The one who built it does not get to bless it.**
- **"Not worth fixing" is a real answer, and it gets recorded**, or the same risk comes back every turn.
- **Stop before the context fills, not after.**
