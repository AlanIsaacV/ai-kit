---
name: plan
description: "Author an objective before any code is written: explore the problem, weigh the real options with the user, and write a draft whose acceptance criteria they approve. Use when the user wants something built, changed, migrated or fixed and its shape is not settled, small work included, or when an objective needs a more specific one opened underneath it. An objective with fidelity-annotated criteria goes to `work`; a symptom with no known cause goes to `debug` first. Triggers on: 'plan this', 'planeá esto', 'quiero hacer X', 'how should we approach', 'ayudame a pensar', 'vamos a refactorizar', 'necesito migrar', 'me gustaría que el sistema haga X', 'esto es más grande de lo que pensábamos', 'abramos algo más chico debajo', 'define the acceptance criteria'."
---

# plan

Read [the host runtime](references/runtime.md) first for tool invocation,
delegation, repository paths and the memory prerequisite.

Turn a request into a written objective, at whatever depth the work actually
sits, and stop there. When the objective is too big for one session, plan one of
its children in the same conversation, and keep going until you reach one a
session can deliver. That one goes to `work`, which executes it.

## The shape this produces, and why it is not a phase list

Objectives nest. This skill writes one at any depth, a root or something more
specific under an existing objective, and going one level down is an ordinary
move, not an admission that the objective above was wrong.

There is no numbered list of phases and no enumeration of the tree underneath:
a grandchild's detail written now uses the least information you will ever have,
and once approved it gets followed even when known wrong.

What you *do* fix now: this objective, its constraints, what is out of scope,
and a rough orientation of the areas involved, its probable children left as
prose there — enough to judge whether a child is worth opening.

## Hard rules

1. **Never implement anything.** This skill writes the objective and stops. If
   the user says "just do it", write the objective first: it is what makes the
   rest of the work checkable.
2. **Every assumption gets written down.** Not asked about, necessarily —
   written, in the draft's section for them: a silent one is how what you build
   diverges, invisibly, from what was wanted.
3. **The user decides on the real text, never on a headline.** Step 6's message
   carries the objective, what is out of scope and the criteria, lifted verbatim
   from the draft — except the one consequence step 6 has you select, holding no
   graded text — so what got approved is what gets graded; `verify` reads the
   draft, not the conversation. **Your judgment calls and the still-open
   questions** go to the user earlier, in step 4's round, whenever it runs,
   including when step 6's feedback opens a new one: cheapest to correct there.
4. **A library version, an SDK shape or a provider API is resolved, never
   recalled.** Your training data lags releases. If the plan turns on an external
   dependency, look it up — `context7` if available, otherwise the pinned source
   in the dependency tree, otherwise the web — and cite what you used.
5. **Conversation in the user's language; everything written to disk in
   English.** Two copies cross that line on purpose, since a translation would be
   a second text: `## Request` holds what the user said in their words, and step
   6's message shows the draft's text as it stands.
6. **Never invent a path, a name or a number.** If you need one and cannot
   derive it, that is a question or an assumption, and both have a home.
7. **Never write a state edge.** A `planned` objective has no state edge at all.
   The edge saying execution started is `work`'s to write when it starts:
   authorship finishing is not a change of state.
8. **The parent is context, never a constraint.** Nothing here derives a
   requirement, a criterion or a refusal from the objective above.

## The memory log

Read `references/procedures/the-memory-log.md` before the first `memory`
command: the log, its twelve commands, what `memory kinds` alone reports, and
how `--dir` reaches another repository's log. `memory state` reports the
objectives in the log with each one's `root`, `parent`, `children` and `depth`.

A parent, a child or an `adr` in another repository is one flag away:
`memory query --dir <another-repo> --kind objective --current` lists its
objectives from here. `state` needs no flag: it reads parentage from every edge
in the store, so a parent or child in another repository is named with its `root`.

## Steps

### 1 — Understand the request, place it in the tree, then go look

Read what the user asked for. Then find out where it sits:

```bash
memory state
memory query --plan <tree-slug> --kind objective --current
```

`state` takes no plan filter: `--plan` is accepted and ignored there, because
parentage belongs to the log. Several roots in one log are normal.

These cases are the whole placement decision:

- **Nothing open that this belongs under** — you are writing a root objective.
- **The request is more specific than an objective already open** — you are
  writing that objective's child. Take the parent's id and its tree slug from
  `state`.
- **The request *is* an objective already open whose draft already carries
  `## Acceptance criteria` with a fidelity line on each one** — it is authored,
  and re-authoring would move settled criteria. Point the user at `work`.
- **The request is that those frozen criteria are *wrong*** — a **supersede**,
  and yours. Write a new objective with the criteria the user wants, and in step 7
  link it with `--type supersedes` to the one it replaces. A root's `## Request`
  holds what the user said when replacing it, here, verbatim, not the replaced
  one's request. Editing frozen criteria in place is what is refused; `work`'s gate
  routes criterion feedback here.

The line between the last two is "run this" versus "these criteria are wrong":
the second is never applied by the thread that will be graded against it.

In a trii repository, sentrii holds its cases, hypotheses, proposals and causes,
and a plan written without them can propose what was already tried or refuted.
Read it here — `explore` has no cerberus-gw tool — following
`references/procedures/reading-sentrii.md`, with `<repo_root>` = the target
repository. Its records go into the draft's `## Findings` beside `explore`'s,
each cited as `sentrii:<id>` with its `recorded_at` date.

Then investigate before forming an opinion — launch the `explore` subagent
rather than reading widely here, so this context stays free for the objective:

```
topic: <the one question that decides the shape of this work>
repo_root: <absolute path>
scope: both
```

Arriving from step 8's descent into a child, this invocation also carries
`prior_findings` and asks for revalidation, as step 8 specifies.

Fold its `findings` into your understanding and keep its `gaps` for the draft's
"What I don't know". Keep the findings' `path:line` evidence intact: a parent's
draft carries them under `## Findings`, and without the anchors the next level
down explores the same thing twice.

#### When the cause is not established, `debug` runs first

Check this here, before step 2 proposes anything: from step 5 on you write
criteria, and criteria written against an unestablished cause freeze a guess.

The test is narrow, and it is **not** "the request mentions a bug":

- **The work turns on *why* something is failing, and nobody can say why** — the
  symptom is known, the cause is not, and what to build depends on which it turns
  out to be. That goes to `debug`.
- **The cause is understood and what is left is to build the fix** — somebody can
  state it in a sentence and point at where it happens, whether they found it
  five minutes ago or six months ago. That is an ordinary objective and it is
  yours. A bug being the subject changes nothing about the shape of the work.

The line is whether the criteria you are about to write depend on an answer
nobody has. When they do, read [sending to `debug`](references/sending-to-debug.md)
now: it invokes `debug` in this conversation with the symptom, the tree slug and
`explore`'s findings, and says what each of its three outcomes gives you.

When you were invoked *from* `debug`, this check is already answered and is not
sent back, which would loop: read [invoked from `debug`](references/from-debug.md)
now — what it handed you is what you author against.

#### Show the immediate parent, and say what it is not

When the objective you are about to write has a parent, show it to the user
before writing anything — its title and its id, straight from `state`:

> Esto queda debajo de **`<parent title>`** (`<parent id>`). Te lo muestro como
> contexto, no como límite: sirve para que veamos si lo que vamos a hacer aporta
> ahí, pero no decide nada de este objetivo.

Say it in those terms, because it is true — the parent shows what this objective
serves, and nothing else:

- It adds no requirement: a constraint binds only if written into *this* draft.
- It adds no criterion: the parent's would grade a child against work it was
  never scoped to do.
- It is never a reason to refuse — not the depth, not "the parent does not
  mention this", not "that belongs to a sibling". If the request does not fit
  under it, it is a root or a child of something else: say which, and go on.

Only the *immediate* parent is shown: the whole chain is a wall nobody reads.

### 2 — Open with a proposal, then stop

With `explore`'s findings in hand, and before anything closed, put a proposal in
front of the user in prose: what would get built, in what form, how that improves
on today, and the real options with a recommendation. A closed question first
gets accepted with nobody having seen the whole idea.

It runs every time: a clear shape, or arriving from `work` or `debug`, makes it
shorter, never absent.

When there is more than one reasonable way, give two or three options, each with
what it costs and buys, and which you would pick and why. The user chooses; never
pick silently, and never present a single option as the only one.

When you were invoked from `debug`, its candidate fixes are the options, by
layer: read [invoked from `debug`](references/from-debug.md) now for how every one
is grouped and presented.

Options that turn on an external dependency get rule 4 applied first — resolve
the version, then present the option.

Before presenting them, read what this repository already chose in the areas the
options touch, one area at a time:

```bash
memory areas --kind preference
memory query --scope both --kind preference --about "<one of the areas the options touch>" --current
```

`areas` names the areas with a recorded choice, in this repo's log and the
user's; `query --scope both` reads an area's live answer from both, newest first. **`--scope both`, not the default**:
alone, `query` reads this repo's log only, and a choice promoted from another
repository applies here too. No `--plan`: these records belong to the
repository, not to a tree. Read per area, not in bulk, to stay under the count
at which `query` answers `count: N, returned: 0`, which `--fields` and
`--body-lines` do not move. `--fields id,at,title` is the citation below, and
`--body-lines 0` keeps the reasoning out of this thread.

What comes back goes **beside** the options, as context, never in place of one:

> Opción A: consultas generadas. Opción B: un ORM. Contexto: hay una preferencia
> registrada para este repo que dice consultas generadas y no ORM
> (`01KZ…`, 2026-03-14). No decide esto — te la muestro para que la tengamos a la
> vista.

**Every option that would have been presented is still presented**, including the
one the recorded choice argues against: a round costs less than a months-old
choice silently dropping an option. A recorded choice is a fact about what was
picked before, never a reason to present fewer options or one as settled; if the
round finds it wrong, step 7 says where a choice outliving this tree belongs.

**Then stop and wait for the reply.** No closed question goes out before it. A
reply that changes the shape gets a revised proposal and another stop.

### 3 — Ask only what is genuinely ambiguous

What the reply to the proposal settled is not asked again. Ask when the answer to
what is still open changes what gets built:

- the outcome is clear but the surface is not — which endpoints, which screens
- two or more reasonable approaches the reply left open lead to materially
  different work
- an unresolved decision sits underneath everything else — data model,
  ownership boundary, sync vs async
- there is no way to tell when this is done

Ask those in one `AskUserQuestion` call, multiple choice where the options are
discrete. Do not ask a question whose every answer leads to the same next step.

One answer sends you backwards: **"we don't actually know why it does that."** Go
back to step 1's `debug` check with it — the criteria are not written yet, which
is the only reason this is still cheap.

Everything you did **not** ask — every judgment call you made to keep moving —
goes on the table in step 4 and then in the draft under Assumptions, so nothing
you decided stays invisible.

### 4 — Check your judgment calls before any file exists

Nothing is written yet, so this round is cheap: in a draft the same correction
costs a rewrite and another approval.

Give every judgment call you made as **numbered prose, one line each** — what you
decided, the alternative it displaced, and where the decision came from:

> 1. Los rechazos van dentro del record de `decision` como campos, no como
>    records aparte — desplazó un record por opción rechazada. Origen: `my call`.

Provenance is a closed set of three values:

- **`you chose this`** — the user picked it, in this conversation, when asked
  about *this* decision, or let stand the single-level line step 4 put to them as
  their pick (the exception under step 4's labeling).
- **`their words`** — it is in something they said or wrote, close enough that
  they would recognize it as theirs.
- **`my call`** — you decided it. This is the default, and it stays the default
  for every assumption nobody has looked at yet.

Answering a nearby question never promotes an assumption to `you chose this` —
the single-level line under step 4's labeling is the one stated exception — nor
does a multiple-choice answer touching the same area: it answers the question
asked, not what was decided around it, as six assumptions in
`plans/loop-ergonomics/draft-objective.md` show.

Then ask, in two halves that stay distinguishable:

- **The discrete questions, batched.** Everything still open whose answers are a
  short closed set goes in **one** `AskUserQuestion` call — one call for the whole
  round, not one per question.
- **The open ask, on its own.** Multiple choice cannot carry "number 3 is wrong"
  or "you missed an entire area", so ask for both in words:

> Arriba están las suposiciones numeradas. Corregime cualquiera por número —
> decime cómo va en realidad — y decime qué falta que no esté en la lista. Si
> alguna opción de nivel nombra un test que no querés, tachalo o corregilo acá.
> Todavía no escribí nada, así que corregir acá no cuesta nada.

This round covers the assumptions, the open questions, **the premise** — step 5's
first beat, the draft's largest judgment call — and, when the objective looks
executable, **what looks irreversible** and **the level**. What looks
irreversible is one numbered line per candidate, read against step 5's test, or
one line saying nothing passes; corrected by number, and confirmed at step 6. The
level is one closed question among the batched ones, offering the levels step 5
defines, each description written for this objective and naming the unit tests of
levels 2 and 3 for the open ask to strike or correct; it is the user's pick. When
a level adds nothing concrete over the one below, read
[a level not offered](references/level-not-offered.md) now. When step 5's rules
leave only level 1 there is no question: the level is one more numbered line
with its reason. A parent declares neither, so both stay out when it looks like one. The objective,
constraints, criteria and out of scope stay out too: they reach the user in step
6's message, verbatim from the draft.

Then update the labels from what they answered, and only from that: corrected in
words is `their words`; chosen in a question about that assumption is `you chose
this`; untouched keeps `my call`, however obvious. The one exception: the level
line put to them as their pick when only level 1 is offered, left standing, is
`you chose this`.

### 5 — Decide whether this objective is executable, then write the draft

When this objective builds or changes a tool an agent consumes, read
[the agent-tool standard](references/agent-tools.md) now: its baseline goes into
`## Premise`, and its checklist items become this objective's criteria.

**First, say what would have to be true for this to be worth building at all.**
None of the five parts below asks whether it is true, and every criterion can come
back met on work that should never have started.

State it as a hypothesis, one line that could turn out false: not "users need a
way to export" but "the people asking for export want a file they can mail, not an
API". Name the **cheapest observation that would show it is false**, and put it in
one of exactly three places, chosen mechanically, not by how risky it feels:

- **It can be run now, from here.** A grep, a file read, a query against
  something this turn already reaches, a version resolved under rule 4. Run it
  before you write a single criterion, and write what it returned into
  `## Premise`.
- **It cannot be run from here, and the first cut is it.** Then `## Cut` is
  `first`, `## Landing condition` is `deployed` or `user-saw-it`, and
  `## Premise` names the cut as the falsifier and says nothing more: a first cut
  already goes in front of somebody.
- **Neither.** The premise is taken on faith, an assumption: it goes in
  `## Assumptions I made` and gets its record in step 7, which keeps it in front
  of the user through `work`'s step 1. Write `nobody checked` on the falsifier
  line, never leave it empty, so an unchecked premise reads as one.

A premise that comes back false produces no objective, not a smaller one: say what
you observed, and go back to what the user was actually after.

An objective is **executable** when one session can deliver it and somebody else
can check it afterwards. That is a test with five parts, and it has to pass all
five:

- **It delivers something demonstrable.** At the end you can show it working:
  not "the layer is refactored" but "you can cancel an order and see the reason
  recorded". On a `first` cut the bar is *usable*, not complete: somebody can do
  it end to end, in one shape and badly, and say whether it was worth building.
- **It fits one session with room to spare.** Context that fills up starts
  forgetting the objective. When in doubt, split. This asks only whether one
  session can *hold* it; how much goes in is `## Level`, and not yours to answer.
- **It is worth doing on its own.** If it only makes sense once a sibling
  objective lands, either merge them or do that one first.
- **It names what it does not cover.** Two or three non-goals: the cheapest scope
  control there is.
- **It says how it serves the objective above it**, in one line. If that line is
  hard to write, that is the signal — ask the user before going further.

An objective that fails any of the five is a **parent objective**: written and
recorded like any other, completed by its children closing, not by a verification
pass, since no single session executes it.

**The heading over the criteria is what says which of the two you wrote**, and
you write one heading or the other, never both in the same draft:

- **`## Success criteria`, with no fidelity line anywhere in the draft** — not
  executable. Observable statements about the whole objective, met when its
  children are. They describe the outcome and never name a child, which would be
  a phase list going stale the moment the tree changes shape.
- **`## Acceptance criteria`, numbered, with a `fidelity required:` line on
  every criterion** — executable, and that section is the only thing `verify`
  grades.

`## Acceptance criteria` is the exact heading `verify` reads, so a criterion under
any other is never checked; fidelity lines under `## Success criteria` promise a
verification pass with no honest way to run.

Write `.ai-kit/plans/<objective-slug>/draft-objective.md`. You coin the slug
here, and it is the record's own `slug` too: step 7 puts it on the objective's
batch line, taken exactly as given. Derive it from the title the way the tool
would: lowercase, every run of characters outside `a-z0-9` collapsed to a single
hyphen, no leading or trailing hyphen, at most 60 characters — truncate there and
trim any hyphen the cut leaves behind. One directory per objective, flat: the
nesting lives in the log. It goes under `.ai-kit/`, not the repository root: the
`memory` CLI keeps that directory out of git with a `.gitignore` containing `*`
that it writes inside it.

If a draft for that slug already exists, the slug is another objective's: pick
one that distinguishes this one, and use it in step 7. Run the lookup in
`references/procedures/finding-a-draft.md`, with `<file>` =
`draft-objective.md`, `<slug>` = the slug derived above, and `<root>` = the
absolute `root` step 1's `memory state` reported on `current` for this draft's
repository, pasted literally. Read it the other way round: exit 0, from either
location, means taken; only exit 1 means free; exit 2 is not an answer. A new
draft is always written under `.ai-kit/`, never the legacy `plans/`.

#### A parent objective's draft

When the objective is not executable, read
[a parent objective's draft](references/parent-draft.md) now: the template, with
what each of these sections holds, in this order:

```markdown
# Objective: <one line>
## Request
## What I understood
## Findings
## Objective
## Premise
## Landing condition
## How this serves the objective above
## Assumptions I made
## What I don't know
## Constraints
## Out of scope
## Success criteria
## Orientation
## Sources
```

#### An executable objective's draft

```markdown
# Objective: <one line>

## Request
<Root objective only; a child leaves this section out. What the user said, verbatim
and in their language, quoted rather than restated.>

## What I understood
<The problem in your words, with enough detail that a wrong reading is
obvious to the user. Not a restatement of their sentence.>

## Deliverable
<What will be demonstrably working when this is done. One paragraph.>

## Premise
<What has to be true for this to be worth building, in one line, stated so it
could be false. Inherited from the nearest ancestor that declares one, unless
this objective narrows it.>
<`Falsified by:` the cheapest observation that would show it is not — what it
returned when you ran it here, or `the first cut itself` on a `first` cut, or
`nobody checked` when it is being taken on faith and carried as an assumption.>

## Cut
<`first` or `iteration`. On a first cut, one line per thing you moved out of the
criteria to get there — prose, not records, and not promises.>

## Level
<One of `1 — Validar` | `2 — Sólido` | `3 — Completo`, exactly as the user picked
it in step 4's round, or as they let it stand there when it was the only level
offered. Their pick and never yours. On level 1, one line after it
per thing left out of this objective — prose, not records.>

## Irreversible
<If this goes wrong, does reverting and fixing leave something that cannot be
reconstructed? `none`, or a list with one line per item: what the change does and
what could not be reconstructed.>

## Landing condition
<One of `worktree` | `committed` | `merged` | `deployed` | `user-saw-it`, and who
does it. Never written as an acceptance criterion. Under an ancestor that declares
a landing above `worktree`, this objective writes `worktree`, and may add that it
arrives with that ancestor, named by its title: the ancestor is what waits for
the landing, not this objective. A check of this objective that needs the
deployed system is not a criterion here either: it is one line in that
ancestor's `## Landing condition`.>

## How this serves the objective above
<One line. A root objective serves the request that opened it.>

## Assumptions I made
- <each judgment call you made without asking, one line: what you decided, the
  alternative it displaced, and `provenance:` one of `you chose this`,
  `their words`, `my call`>

## What I don't know
- <each open question, including gaps `explore` reported>

## Constraints
- <technical, product, or process limits that bind the work>

## Out of scope
- <what this objective does not touch>

## Acceptance criteria
1. <Observable statement that can fail.>
   - **Protects**: <what breaks if the statement is false> — **kind**: hard-limit | proxy
   - **Verified by**: <the specific check> — **fidelity required**: real-dependency | integration | mocked | code-read | you-run
2. ...

## Files and areas expected
<Best current understanding. Not a contract — deviations get recorded.>

## Open questions carried in
- <anything from memory still unanswered that this objective touches>

## Sources
- <what you read or resolved; library versions with where you checked>
```

Every section the loop reads is in there; `work` extends the sections around the
criteria, never the criteria. A parent's `## Findings`, anchors and all, is what
step 8 hands the child's `explore`.

**Before the criteria are written, decide how much of the objective this one is
for.** `## Cut` is that decision and it takes one of exactly two values:

- **`first`** — the smallest thing that does the job at all, shipped so that
  using it is what says whether it was right. Criteria stop at what makes it
  usable; everything else is named and moved out.
- **`iteration`** — it improves something that already works and is already in
  front of somebody. Criteria are whatever the improvement needs.

On a `first` cut, read [a `first` cut](references/first-cut.md) now: what it
moved out is named as prose under `## Cut`, it lands at `deployed` or
`user-saw-it`, and it checks only a premise about whether anybody wants this.

The two values buy opposite things — `first` trades internal verification for
external, `iteration` is where the ladder below earns its cost — so which one this
is gets asked, never decided quietly: the user knows whether anybody is waiting.

**Then ask how much of the objective goes in, and write the answer under
`## Level`**: a quick thing to validate, something solid, or the complete job.
Each level is defined here once, and what it contains for this objective is
written as the option itself: a description fitting every objective describes
none. No time is in it — no hours, no duration for `work` to compare the clock
against — because a duration is not what the user decides.

There are exactly three levels, and each one contains the one before it:

- **1 — Validar.** The main path, end to end, in one shape. The criteria cover
  that path and nothing else, and it is proven by using it — running the path the
  way somebody would, not by testing its parts. No edge cases, no unit tests, no
  cleanup. What was left out is named, one line each, under `## Level` after the
  level itself: prose, not records, as a first cut's deferrals are.
- **2 — Sólido.** Level 1, plus the error paths and the edge cases that will
  realistically happen, a test for each business rule its description names —
  the only way a unit test is authorized, below — and `real-dependency` fidelity
  on the main path's criterion.
- **3 — Completo.** Level 2, plus what surrounds the change beyond its own path:
  migrating the existing uses of whatever this changes, the documentation,
  robustness past the cases level 2 judged realistic, and retiring what it
  replaces only when it replaces something.

**The level decides which criteria get written, and that is all it decides.**
Level 1 writes criteria for the main path and authorizes no unit test. Level 2
adds one per error path and edge case it took in and one per business rule its
description names. Level 3 adds one per existing use migrated, for the
documentation, and for what is retired when something is. The criteria cover
the picked level's description and those of every level offered below it, item
for item, as amended in that round's open ask; a struck test stays struck. Each
named item gets its criterion — the raise to `real-dependency` as the main path's
fidelity — and nothing unnamed gets one, because the user chose that text, not
the definition behind it. Every level iterates until its criteria are met: the
level never buys or limits retries.

**The level is the user's pick, never yours** — rule 6: a guessed level becomes
a scope nobody chose. It is one closed question in step 4's batched
`AskUserQuestion` round, beside the premise. Each option keeps its label and gets
a description for this objective, in Spanish and short enough to read inside the
question, naming its concrete items: the path level 1 runs end to end; the
error paths and edge cases level 2 adds, each business-rule test by its rule
(`test para: rechazar una transferencia que sobregira la cuenta`), and raising the
main path's criterion to `real-dependency`; the existing uses level 3 moves, its
documentation, and what it retires if this replaces anything. Level 1's
description is always the main path end to end and nothing else: widened, it
picks for the user by another route.

**A level that adds nothing concrete over the one below is not offered.** When one
adds nothing here, when only level 1 remains, or when step 4's round ran without
the level because the objective looked like a parent then, read
[a level not offered](references/level-not-offered.md) now: what a level is
compared against, and how the level reaches the user instead.

Write the level the user picked, or let stand, under `## Level` exactly as its
label reads. `work` copies that line into the freeze `decision` at its step 4,
keeping the scope the criteria were written for on the record beside them.

`## Cut` and `## Level` answer different questions: the cut says whether this is
the first thing anybody uses or an improvement on something in use, the level how
much of this objective goes into it.

**A parent declares no level**, and **no `## Irreversible`**: it is not what gets
built and carries no freeze; each executable child declares its own.

**Then read what the change does, and write it under `## Irreversible`.** The test
is one question: if this goes wrong, does reverting and fixing leave something
that cannot be reconstructed? Read it off what the change does, not how risky it
feels: deleted or overwritten data, a movement of money, something sent outward
and a contract others consume pass; recomputable data does not, however much.
Level 3's *migrating* says nothing about this test.

Write `none`, or a list with one line per item. When step 4's round ran with the
objective looking like a parent, put the candidates to the user in words here,
before writing the section. Each item is confirmed in step 6's gate, as its own
question.

**Each criterion says what it protects, on a `Protects` line above `Verified by`.**
It names what breaks if the statement is false, and its `kind` is one of two:

- **`hard-limit`** — breaking it breaks something named: a host that refuses the
  file, a caller that crashes, a record that goes missing.
- **`proxy`** — it stands in for something else, named: 500 lines so the list
  gets read, the same severity in two runs so the audit is reproducible.

A criterion that is both is a `hard-limit`, because something named breaks. On a
`not-met`, `work`'s triage weighs the line against the size of the miss and
accepts a proxy whose purpose was served; written now, it predates any interest.

**A criterion stricter than what its `Protects` line names is written at the level
it protects, whenever that level can be checked.** "Two audit runs agree on
primary item, anchor and severity" protects a reproducible audit, which needs the
same verdict and every Critical or High of one run appearing in the other as
Critical or High — so that is the criterion, since the stricter bar fails on
changes nobody acts on. It stays only when the protected level cannot be checked,
as a `proxy`.

**You write the kind, the user corrects it at step 6's gate, and it freezes with
the criterion.** Neither `work` nor `verify` reclassifies it, or the building
thread could soften a criterion once the result is in.

**The fidelity line on each criterion is the load-bearing part.** It is decided
here, with the user, before anyone has an interest in the answer: one above
`mocked` keeps verification from reporting the criterion met on a mock. Choosing
`mocked` is allowed, made in the open now.

`you-run` is the fifth value and the only one that names whose turn it is, and
it is written for two kinds of check and no others: one that needs the user's
access — their account, their session, credentials only they hold — and one that
touches production — a deploy, a remote system, gcloud or any cloud resource, a
database or endpoint configured in the environment or in an env file. Every
other check is the agents' to run, under
`## What you run, and what you never run` in `agents/verify.md`: a suite, a
container or a compose stack the run starts itself, a migration into one of
those, an install inside the agent's own account. A check whose reach cannot be
established as limited to what the run started counts as touching production. Where the
objective has to arrive is `## Landing condition`, never a criterion. Under an
ancestor landing above `worktree`, the child writes `worktree` and a check
needing the deployed system goes as one line in that ancestor's
`## Landing condition`, not as a `you-run` criterion: read
[under an ancestor that lands](references/under-a-landing-ancestor.md) now.

Which criteria get the value is read off the check, not how risky it feels, and
they are written `you-run` here: no agent will execute them, so any other fidelity
comes back `unverified` by construction. `implement` leaves a runnable script
and written instructions in `.ai-kit/plans/<slug>/manual-checks.md` and runs
neither, `verify` reports it handed over and never `met`, and `work` asks the user
what happened before the objective closes.

`real-dependency` is left for a check that reaches something real the agent may
still touch — the working tree's own filesystem, a process or a container the run
starts itself — where the bar is above a double and still reachable by whoever
verifies.

**The criteria say whether it works. `## Landing condition` says where it has to
be for that to matter**, and it is a closed set of five:

| Value | What has to have happened |
|---|---|
| `worktree` | Written and verified where it was written. Nothing moved it. |
| `committed` | It is a commit in this repository. |
| `merged` | It is on the branch the team works from. |
| `deployed` | It is running wherever this thing actually runs. |
| `user-saw-it` | Somebody outside this conversation used it and said something. |

**There is no default, and `worktree` is written rather than inherited from
silence.** Left unasked, a tree can close nineteen objectives `met` that never
left the machine. `worktree` is often right — a refactor under a suite lands
there — when chosen *in the open*. A draft written before this section existed
carries none, and absent reads as `worktree`.

**The landing is never an acceptance criterion, and it is never graded.** It
carries no `fidelity required:` line, `you-run` or any other; `verify` never sees
it and `work`'s step 8 triage never asks about it. It is checked at the close,
after verification, review and triage, since nobody ships code a fix may change.

Write the value and who does it. Name the agent only for an act inside its own
account — a local install — never for a commit, a merge, a push, or anything
reaching production or a remote system: `agents/implement.md` rule 9 prohibits
commits and pushes, and those acts are the user's. Write the condition as the
observation — "the change is on `main` and CI is green on it", not "push the
branch" — because that is what the user confirms.

On a `first` cut the value is not a free choice but `deployed` or `user-saw-it`:
read [a `first` cut](references/first-cut.md) now for why.

Declare the landing on the objective that actually arrives — usually the one
whose `## Success criteria` somebody outside the room would recognise — and let
the children under it write `worktree`. When choosing which objective that is, or
writing a child under an ancestor that declares a landing above `worktree`, read
[under an ancestor that lands](references/under-a-landing-ancestor.md) now.

What happens to the landing at the close is `work`'s step 9, and how an ancestor
that declares one waits for it is `## After the close: the ancestor that lands` in
`agents/record.md`; both are read there, not here.

**A unit test is authorized here or nowhere.** `agents/implement.md` prohibits
one nobody asked for; what authorizes it is an acceptance criterion naming the
business rule it covers. The naming is the whole condition — "the module is
tested" authorizes nothing, "a transfer that would overdraw the source account is
rejected" authorizes exactly one test and says what it asserts.

**That is not a call to make on your own, and it is not a separate ask.** The
rules worth a test are named, one by one, in step 4's round in the description of
the level that adds them — level 2's, inherited by level 3 — and struck or
corrected in that round's open ask. Each test left in what the picked level covers
becomes a criterion naming its rule; a struck one gets none, by design, and a
description naming none is ordinary. At level 1 there is none: its main path is
proven by using it.

**Assumptions** makes "don't assume anything" auditable, and **Out of scope**
stops the work quietly growing: push for two or three entries even when the user
shrugs.

Once any draft is written — root, parent or executable — read
[the cold read](references/cold-read.md) now, before step 6's first message.

### 6 — Show the objective in chat and wait

What the user lets through here is what gets built and graded. `work` in this
same turn does not show the criteria again; only its earlier-session gate does.

**An executable objective goes over as one message, lifted verbatim from the
draft**, each part from its section under rule 3. The one clause you select:
`Si es falsa` lifts the `Falsified by:` line and names which of three fixed
consequences follows. The message is the read; it asks nobody to open the file.

The form is fixed, and the parts are always these, in this order:

> **Premisa** — <`## Premise`, the claim in its one line>
> **Si es falsa** — <the `Falsified by:` line and what follows from it: there is
> no objective at all, or the first cut is what will tell us, or nobody is going
> to check and we are betting on it>
> **Nivel** — <`## Level`, the line the user picked, or let stand when it was
> the only level offered, and the lines under it naming what was left out>
> **Irreversible** — <`## Irreversible`, `none` or its list>
>
> **Entregable** — <`## Deliverable`, or `## Objective` when that is the heading
> the draft carries>
>
> **Fuera de alcance**
> <`## Out of scope`, and on a first cut what `## Cut` moved out>
>
> **Criterios de aceptación**
> <`## Acceptance criteria`, each criterion with its `Protects` line, its
> `Verified by` and its fidelity>
>
> El draft quedó en `.ai-kit/plans/<slug>/draft-objective.md`, y lo de arriba es
> copia textual, así que no hace falta abrirlo. Estos criterios y la fidelidad que
> pide cada uno son los únicos contra los que se va a verificar después, y no se
> cambian una vez que arrancamos. Lo mismo vale para lo que protege cada uno y si
> es `hard-limit` o `proxy`: si un kind está mal, es acá donde se corrige. Contame
> por chat qué está mal, o decime que va — el archivo lo reescribo yo con lo que
> me digas, no hace falta que lo edites.

**Each item under `## Irreversible` is then asked as its own question, in this same
gate.** Right after the message, in `AskUserQuestion`: one question per item, naming
the item in the question, never one question covering the list. `none` asks nothing.

> ¿Confirmás esto, sabiendo que si sale mal, revertir y arreglar no lo reconstruye?
> <the item, as it reads under `## Irreversible`>

It is confirmed once, at approval: every item as the draft states it gets its own
yes, and a *no* is feedback like any other. `work` writes the confirmed items at
its step 4, on an `Irreversible:` line beside `Level:` in the freeze.

**A parent objective goes over without that message**: it declares no level and
no `## Irreversible` and nothing executes it, so the scope and the judgment calls
are what matter:

> Escribí el objetivo en `.ai-kit/plans/<slug>/draft-objective.md`. Lo que decidí
> sin preguntarte es lo que ya vimos en las suposiciones numeradas. Contame por
> chat qué está mal — el archivo lo reescribo yo con lo que me digas, no hace falta
> que lo edites.

Both forms lift the draft's `## Cold read` verbatim above `El draft quedó`/`Escribí`.

Then stop. Do not proceed on silence.

Feedback comes back in chat, and applying it is yours. A judgment call it
introduces that the round never covered — a new decision, an alternative not
weighed, a newly open question — goes back through step 4's round before you
touch the file, so no rewrite rests on an assumption the user has not seen.

Then rewrite the **whole file**, not the parts that changed: a draft patched in
place becomes a collage that no longer agrees with itself. Afterwards, name the
sections that moved:

> Reescribí el archivo. Cambiaron **Assumptions I made**, **Out of scope** y el
> criterio 3.

That line is an index of what moved. Whatever of those sections goes in chat beside
it is lifted verbatim, under rule 3: a paraphrase of a criterion is a second text.

### 7 — Commit it to memory

Only once the user approves: memory records what the draft settled.

`--plan` names the **objective tree**, not this objective. For a child, take it
from the parent's record — `origin.plan`, which `state` reports as `plan` —
never coined from the new objective's name. For a root, coin one for the tree,
unless `debug` ran: then use the slug its hypotheses went under, keeping both
behind one query. Never run `memory init` for a child: `init` is for a repo with
no log, and the batch attaching a child is refused in a log of its own.

This step writes the objective, one record per surviving assumption, open
question and settled decision, and the edges attaching them. That is a dozen
records with multi-paragraph bodies, a script rather than a command line, so they
go as files appended by commands that read them.

Read `references/procedures/writing-a-batch.md` and
`references/procedures/shell-discipline.md`: how
the files are written and read, what a line carries, how its edges name their
endpoints, and why no edge joins two entries of one file.

**It is two files, in this order, and the order is forced.** Every record other
than the objective carries a `derives_from` edge naming the objective, so the log
answers what it left open. That edge names an id one batch cannot give, so the
objective goes in alone, comes back with an id, and the id goes into the second
file by hand.

Both files hang off the root of the repository whose log this objective goes into
— the same `<root>` step 5's lookup joined onto, the absolute path `memory state`
reports as `root` — pasted literally.

First, `<root>/.ai-kit/plans/<objective-slug>/objective.jsonl`, holding exactly one
line — the objective and nothing else:

```jsonl
{"kind":"objective","slug":"<the slug you derived in step 5>","title":"<objective one-liner>","body":"<on a root, ## Request verbatim + Objective or Deliverable + Constraints + Out of scope + the criteria as written>","about":["<area>","<area>"],"edges":[{"type":"derives_from","to":"<parent-objective-id>"}]}
```

```bash
memory add --plan <tree-slug> --batch "<root>/.ai-kit/plans/<objective-slug>/objective.jsonl"
```

**Read the id off the row that command printed — the one whose kind is
`objective` — and type it into the second file.** Never capture it: no
`OBJ=$(memory add …)`, no substitution of any shape.

Then `<root>/.ai-kit/plans/<objective-slug>/records.jsonl`, one line per record,
every one of them carrying that id:

```jsonl
{"kind":"assumption","title":"<what you assumed rather than established>","body":"Provenance: <you chose this | their words | my call>","about":["<area>"],"edges":[{"type":"derives_from","to":"<the objective id the first command printed>"}]}
{"kind":"open-question","title":"<what is genuinely open>","about":["<area>"],"edges":[{"type":"derives_from","to":"<the objective id the first command printed>"}]}
{"kind":"decision","title":"<the choice the conversation settled>","body":"<why this over the alternatives>","about":["<area>"],"edges":[{"type":"derives_from","to":"<the objective id the first command printed>"}]}
```

```bash
memory add --plan <tree-slug> --batch "<root>/.ai-kit/plans/<objective-slug>/records.jsonl"
```

The edge goes on every line of that file, no exception: an assumption without it
is one nothing can ask about later. `edges` is a list, so a line with an edge of
its own keeps it alongside: a `decision` settling a question carried in from an
earlier turn carries its `answers` edge and its `derives_from` in one array.

Each file lands whole or not at all. Exit 1 on either command needs no repair:
nothing from its file landed, so fix the line the refusal named and re-run
**that** command. When it is the second one, the objective is already in the log
with nothing under it: read
[the second batch refused](references/second-batch-refused.md) now — only the
second command runs again, never the first.

`derives_from` takes `"to"`: the child derives from the parent whose id you
have, every record in the second file from the objective the first wrote. `work`
finds the draft by the record's slug. An objective derives from at most one
objective, a second `derives_from` is refused, and a parent cannot be taken back,
so point it at the one it is actually under. **A root has no parent:
drop the `edges` key from its line entirely.**

When you were invoked from `debug`, and only then, read
[invoked from `debug`](references/from-debug.md) now: the objective's line also
carries a `caused_by` edge to the hypothesis of the chain level the chosen fix
attacks.

In the second file: one line per surviving assumption — open until something
answers it — with the provenance label in the body, on its own line. One line per
open question. One line per decision the conversation settled, especially a
chosen option.

That `Provenance:` line is read: `work`'s step 1 shows these records to the user
in later turns, label included. Keep it to one of step 4's three tokens, verbatim.

A `decision` is scoped to this tree, so a choice that outlives it — "we use
generated queries rather than an ORM" — would vanish when it closes. That belongs
in a `preference`, gathered, checked against the repository and carried up to
user scope by `prefer`. **Name it here and do not run it.** Nothing in `plan`
invokes that skill or writes that kind of record: say in one line which settled
choice looks like one, and leave the invoking to the user.

Tag every line's `about` with the areas and paths a future session would search
by: a record nobody can find by filtering is never read.

The first command prints a single row and its kind is `objective`: that id is what
the second file's edges name and what step 8 reports to the user. Judge both
commands by their exit code, not by the text they printed.

Leave the draft file and both batch files on disk, as what was agreed and what
was appended; `.ai-kit/` is already out of git.

### 8 — Descend, or hand off

**If what you just recorded is executable**, the descent is over. Say what was
recorded and point at the next step:

> Objetivo registrado (`<id>`), con N suposiciones y M preguntas abiertas. Los
> criterios ya los aprobaste acá en el chat, así que `work` arranca directo:
> implementa, verifica contra esos criterios y te trae el resultado.

If they want to start now, continue into `work` in this same session; it runs
against the criteria they just read and does not show them a second time.

**If it is not executable**, do not stop at the top of the tree: read
[descending into a child](references/descending.md) now: it plans a child in
this conversation and says when to stop and hand over a prompt instead.

## Key principles

- **The objective is the thing that has to survive.** Every later step is checked against it.
- **Write what you assumed, ask what you cannot assume.** Recording judgment calls is the rigor.
- **The user decides on the real text.** The approval message lifts the draft verbatim.
- **Orientation is a sketch, not a contract.** As a phase list, it makes changing course too costly.
- **Stop at the handoff.** Planning that slides into implementing is planning nobody reviewed.
- **Descending is cheap; detail written too early is not.** One record and one edge open a child.
- **The criteria get read here.** Everything downstream treats them as settled.
