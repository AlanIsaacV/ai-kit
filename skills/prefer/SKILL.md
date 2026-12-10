---
name: prefer
description: "Record a repository's stack and convention preferences, with why each beat its alternative, and check the repo against them. Use when somebody states, questions or retires a preference, wants the repo checked against theirs or them carried to all their repos, or asks which of their repos or kinds of service use X. Triggers on: 'guardá mis preferencias', 'anotá que acá usamos X', 'qué stack usamos en este repo', 'por qué elegimos X y no Y', 'quiero que esto valga para todos mis repos', 'esta convención ya no vale', 'cambiamos de librería', 'revisá si el repo sigue mis preferencias', 'cuántos repos míos usan X', 'why did we pick this library', 'check whether this repo follows my preferences', 'which of my services use this'. Only the user invokes it; plan, work and debug never do."
---

# prefer

Read [the host runtime](references/runtime.md) first for tool invocation,
delegation, repository paths and the memory prerequisite.

Record what this repository chose, and why, in the one place a *why* can live.

A choice has two halves and only one of them needs writing down. **Which library
is at which version is a question the manifests answer at the moment of asking**;
written into a record, it stays unchecked for as long as the record lives. **Why
GORM and not sqlc has nowhere else to live.** So this skill writes the second half
and throws the first half away, by the substitution test `bootstrap` applies to a
README: before writing anything, ask which surface could have been asked for it,
and if one could, do not write it.

## An obeyed preference is a fact about this repository

The user's preference says what somebody would pick; that this repository, of this
kind, picked it is a fact nothing else holds. **The user log knows the opinion;
nothing knew the spread.** So an obeyed preference is written into this
repository's log as an **adoption**, where it used to be skipped.

Three things then come out of the log for free, and one has to be put in:

```
how many repositories        the adoptions promoted to user scope, counted
which repositories           origin.repo, which `promote` stamps on each copy
which kinds of service       the `service/<kind>/` tag every adoption carries
```

Only the third is written down, because it is the only one no surface can be
asked. **The count itself is never written**: a body saying "four repositories use
this" is silently falsified by the next adoption. The tally is read out of the log
at the moment of asking, by step 1.

**One adoption per repository per area, and never one per run**, so the count
means repositories rather than how often somebody ran this skill. A second run in a
repository that already recorded its adoption confirms and appends nothing.

## The order is the whole design

**It reads the preferences already on the record first, and looks at the
repository second**, and the order is not reversible. Reversed, what comes out is
the status quo with somebody's name on it, and the next reader cannot tell a
decision from an accident that got approved. Read first, the exploration has
something to check *against*, which is answerable in a handful of files.

## Two shapes, decided by what step 1 finds

**Preferences already on the record — two passes.** One validates the live ones
against what the repository actually does; one sweeps quickly for the choices
nobody has an opinion on yet. Both go to the same subagent with different prompts,
and only the disagreements reach the user. The confirmed ones that came from user
scope are written here as adoptions, at the cost of one line to the user.

**Nothing on the record — one pass, in detail, and no divergence.** What the user
sees is a **proposal** — a choice this repository made where a real alternative
existed: is it one you would make again, and why — and it is named as a proposal
when shown, because a proposal read as a finding is the failure the order above
exists to prevent.

Nothing here runs on its own. No step of `plan`, `work` or `debug` calls this
skill; a human invokes it, and it records what they settle and stops.

## Hard rules

1. **The live preferences are read before anything explores the repository.**
   Step 1 runs to completion before step 2 starts, with no fast path where the
   exploration goes first: that the log is empty is one of the things step 1 is
   there to establish, and it decides which shape the whole run takes.
2. **Nothing is written that a manifest, a lockfile or the code can be asked.**
   No version, no package name as a fact, no directory listing, no "this repo uses
   X". The record carries the choice and the reasoning that made it worth making,
   and the reader gets the inventory from the tree, where it is always current.
3. **Every `preference` is written with no `--plan` at all**, and never under a
   sentinel plan slug invented for this skill, because a preference is true of the
   repository rather than of one objective inside it. **Omitting the flag is not
   enough**: the CLI falls back to the `AI_KIT_PLAN` environment variable when the
   flag is absent, stamping the record silently at exit 0. Every command in this
   skill runs under `env -u AI_KIT_PLAN`, and every write checks that
   `origin.plan` is absent from the record `add` prints back.
4. **Preferences are read with `--kind preference`, per area, never in bulk.**
   Past a match count `memory kinds` reports, `query` returns `count: N`,
   `returned: 0`, `truncated: true` at exit 0 — an answer-shaped non-answer. One
   area at a time keeps a *repository*-scope read below that limit, and this skill
   never widens the setting. A user-scope area grows one adoption per repository,
   and rule 13 carries that read past the threshold intact. `--fields` and
   `--body-lines` do not move the limit: the guard counts matches before it
   projects them.
5. **What costs the user attention is divergence, not an enumeration.** A
   preference the repository already obeys is recorded, by rule 6, and is still
   never a round: the obeyed ones go up as one batched line asking whether any of
   them has a local reason worth writing, not as one question each. The record
   and the attention are separate budgets, and this rule spends only the second.
6. **A preference this repository obeys is written into this repository's log,
   even when the user log already says the same thing.** That is the adoption.
   **Exactly one per repository per area**: before writing, check that this
   repository's own log has no live preference for that area already — a second
   run confirms and appends nothing, or the count stops meaning repositories.
7. **A preference that replaces another is written with the `supersedes` edge in
   the same breath.** Without the edge both records answer `--current`; the
   newest-wins convention is computed in exactly one place, the `live` field of
   `memory areas`. **The single-live-answer invariant is about this repository's
   log.** At user scope an area holds one live record per repository that adopted,
   which is the aggregate rather than a missing edge, so a user-scope `live` from
   `areas` names the most recent adoption and **is not the answer for that area**;
   rule 13 is how the answer is read. **No edge this skill writes ever lands in
   the user log**: `link --scope user` is accepted at exit 0, and a `supersedes`
   there retires another repository's adoption on evidence nobody in this session
   has seen.
8. **A preference's first `--about` tag comes from an area that already exists in
   the log.** Inventing a new one is allowed only when the user says so, in words.
   Nothing in the CLI enforces either the position or the vocabulary; the existing
   areas *are* the vocabulary, and two writers keying the same question as
   `persistence` and `database` is how a log stops answering.
9. **Every preference this skill writes carries the repository's service kind as
   a secondary tag, `service/<kind>/`.** It is a facet and never the first tag,
   and rule 8's discipline applies to it: reuse a `service/*` facet the log already
   carries, and coin one only on the user's word. The kind is proposed from
   evidence and confirmed by the user; a repository nobody can classify gets an
   `open-question` and no facet, because a guessed facet corrupts every count
   taken through it afterwards.
10. **Promotion to user scope is offered and never performed unasked.** The offer
   is the skill's; the act is the user's.
11. **Discovery is delegated to the `explore` subagent, and what it read is
   discarded.** The manifest inventory never enters this thread and never enters
   the log. This skill launches no other subagent and defines none.
12. **Read-only over the repository, with the log as the single exception.** No
    file is edited, no `docs/` is created, no scratch file is left behind. Never
    edit the log by hand.
13. **Every preference read that reaches the user log — `--scope user` or
    `--scope both` — carries an explicit `--limit`, and the aggregate is computed
    from the records rather than from `count`.** Past the threshold the count
    survives and every `origin.repo` and facet tag is withheld, which is the half
    the aggregate is made of. `--fields` does not stand in for `--limit`: the guard
    counts the matches before it projects them. Where a read is for the aggregate
    alone, `--fields title,about,origin` is exactly the three fields it is computed
    from. Count **distinct `origin.repo`** over the returned records, never
    records: a repository that changed its mind contributes two records and one
    repository.
14. **It records and stops.** No objective, no acceptance criteria, no fix, no
    invocation of `plan`, `work`, `debug`, `ask` or `bootstrap`. When the run turns
    up work worth doing, name it in one line and leave the next move to the user.
15. **Conversation in the user's language; everything written to disk in
    English.**

## The memory log

Read [the memory log](references/procedures/the-memory-log.md) for the
log, its twelve commands and what `memory kinds` reports; the steps below write out
the flags of each command this skill runs.

To read what another repository already recorded, pass `--dir` and point it
there — `env -u AI_KIT_PLAN memory query --dir <another-repo> --kind preference`
answers out of that repository's log from wherever this session is standing.
Reach for it when the user says they settled this somewhere else: a preference
filed next door is the record you are otherwise about to write a second copy of.
It is a read and nothing more — the writes below stay in the repository this
session is standing in, and the subsection after this one says why.

### Every command here clears `AI_KIT_PLAN`

That is why `env -u AI_KIT_PLAN` sits in front of every `memory` command in the
steps below. When `--plan` carries nothing the CLI reads `AI_KIT_PLAN` from the
environment, so an exported variable changes what this skill writes *and* what it
reads, silently and at exit 0. Measured:

```
AI_KIT_PLAN=some-tree add --kind preference --about persistence
                                    →   origin.plan: "some-tree"   (hard rule 3 defeated)
AI_KIT_PLAN=some-tree areas --kind decision,adr
                                    →   count: 0, where the same call with the
                                        variable cleared enumerated the log in full
```

A plan-bounded read still returns records written with no plan, so step 1's reads
come back complete under an exported variable only while every preference really
is plan-less, which is the write half's job. Clear it on both.

**The check is not the same field on both halves.** On a **read**, the response
echoes the plan it resolved in a top-level `plan`: `""` when nothing named one,
and anything else means the environment named it for you. **Of the five commands
this file cites**, the split is:

```
areas, query    →  carry a top-level `plan`
add             →  ['path', 'record'] — no top-level plan
link, promote   →  no top-level plan
```

On a **write** there is no top-level `plan` to read; the field that answers is
**`origin.plan`, inside the record `add` prints back** — absent when the write was
plan-less, present and naming the tree when it was not. That is the check hard
rule 3 names and the one step 5 runs. There is nothing to check on `link` or
`promote`: an edge carries no `origin`, and `promote` copies records with whatever
`origin.plan` they already had, so a stamp is caught at `add` or carried into a
second append-only log.

**The log is the one belonging to the repository this session is standing in**, so
no `--dir` appears on any command in the steps below — the one read that reaches
another repository is named in the section on the memory log above, and it writes
nothing. Taking a path as an input would mostly buy a way to file one repository's
choices in another's log.

With no `--dir`, every command resolves the log from whatever directory the session
is standing in, silently and at exit 0. So print the repository once, at the top of
step 1, and say it back before anything is written:

```bash
git rev-parse --show-toplevel
```

Empty output means the session is not inside a git repository at all, and that is
a stop: say so and ask the user to run this from the repository whose preferences
they want recorded.

### What this skill writes, and under what

```
(no --plan)   --kind preference
(no --plan)   --kind open-question
```

**No `--plan` on either, and no sentinel slug**: a choice about which library this
repository uses outlives every objective tree in it, and filed under a tree's slug
it would vanish from view when that tree finished. A `--plan`-bounded read **does**
return a record written with no plan. Measured, against a log whose only preference
was written with no `--plan`:

```
memory query --plan some-tree --kind preference --current   →   count: 1
```

That line is a measurement and not a read this skill performs. It shows that a
later session working an objective tree gets these records, because a plan-bounded
read filters out records of a *different* plan, not records of none.

`--kind preference` is the kind for a choice and its reasoning. It requires no
anchor — `memory kinds` reports `anchored_kinds` as `gotcha` alone — because a
preference is about a choice, not about code that exists at a line.

**An adoption is that same kind, and deliberately not a new one.** `memory kinds`
has no `adoption`, and what distinguishes "I would pick Goose" from "this
repository picked Goose" is which log the record is in, which the CLI already
carries in `scope` and, after promotion, in `origin.repo`. The one thing an
adoption has that a bare preference does not is the facet:

```
--about <area>,service/<kind>/[,<path-prefix>/]
         ^ the question         ^ what this repository is
```

Both tags are ordinary `--about` entries and the CLI treats them identically; the
positions are this skill's convention, per rules 8 and 9. A tag ending in `/`
matches by prefix, so `--about service/` reaches every kind at once and
`--about service/worker/` reaches one. Measured, on a user log holding 30 records
tagged `migrations,service/api/` and 2 tagged `logging,service/worker/`:

```
--about service/                    →   count: 32     (prefix, both kinds)
--about service/api/                →   count: 30     (one kind)
--about migrations,service/worker/  →   count: 35     (union, not intersection)
```

**Comma-separated tags are OR**, so "which of my API services use Goose" is not a
query. Read the area, then group the returned records by their own facet tags —
which is what step 1 does, and why rule 13 insists the records come back rather
than just their count.

`--kind open-question` carries a probe that came back unanswered, following
`bootstrap`'s precedent. It is not a weaker `preference`: it says nobody in the
room knew, so the next run does not read the silence as "there is nothing here".

## Steps

### 1 — Read the live preferences, before looking at the repository

This is the step hard rule 1 protects: nothing has explored anything yet, which is
what makes what comes back trustworthy.

Print the repository first, by the section above, and name it to the user in the
same turn — it is the one value everything else lands in.

```bash
git rev-parse --show-toplevel
env -u AI_KIT_PLAN memory areas --kind preference
```

One call answers for both scopes. `areas` takes no `--scope` — it reports the
repository log and the user log separately inside one response — and `--kind`
decides both which areas appear and which record is `live` in each one, among
records of that kind alone.

Read five things out of it, per scope:

- **`count`** — **the number of areas in that scope, and not the number of
  records.** It is exactly `len(areas)`, and it counts settled records' tags too:
  one preference tagged `persistence,tools/db/` gives `count: 2`, two sharing the
  single tag `persistence` give `count: 1`, and a tag whose every record was
  retired still adds one. Never report it to the user as a number of preferences.
- **`records`, on each row** — how many records carry that tag, settled ones
  included. **This is the per-record number**, per area by construction; the
  other honest source for one is the `count` the per-area `query` below returns,
  which is the live records for that area alone.
- **`areas`** — one row per `--about` tag any preference carries. **`count: 0` with
  `areas: []` in both scopes is the no-preferences branch**: `add` refuses a record
  with no tag at all (exit 1), so under `--kind preference` no rows and no
  preferences are the same state. **That is the signal, and nothing on disk is.**
  Every `memory` command creates the location it resolves, a read as much as a
  write, so `.ai-kit/` existing proves nothing. On a repository the loop has
  worked in without ever running this skill, the empty branch is the ordinary
  answer.
- **`live`** — the record that currently answers for that area: its `id`, `title`
  and `at`. **`live: null` is not the same as an absent area**: every record
  carrying that tag has been settled by something that supersedes or answers it —
  `records: 1, live: null`, with the per-area `query --current` returning
  `count: 0`. Step 5 says what to do when you are about to write into an area in
  that state.
- **`key`** — `true` when that tag was the record's *first* `--about` entry. It is
  reported and never enforced, and step 5 is where it gets honoured.

**A `service/*` row is a facet and not an area.** By rule 9 every preference this
skill writes carries one, so those rows appear here alongside the real areas;
nothing is queried for them as though they were a question, and they are not
counted in the number of areas reported to the user. Their `records` give the
one-line shape of the user's whole log: `service/api/ records: 30` says thirty
adoptions came out of repositories of that kind. Read them, do not round on them.

Then read the live preference for each real area it named, one area at a time:

```bash
env -u AI_KIT_PLAN memory query --scope both --kind preference --about "<area>" --current --limit 200
```

`--current` drops what something explicitly supersedes or answers, which for
preferences is exactly the retired ones. **`--scope both` is not optional**: it
reads this repository's log and the user's as one answer, each record naming in
its own `scope` which of the two it came from, and the default reads this repo's
alone. A validation pass that never saw a preference promoted from another
repository cannot report this one as diverging from it — the silence reads exactly
like agreement. `count` is how many matched and `returned` how many came back; they
part company only when the answer was cut, which `truncated` reports. An empty
`records` here is an area with nothing live in either log.

**`--limit` is rule 13, and it is the load-bearing flag in this step**: the
user-scope area adoptions accumulate in is the one place in either log that grows
past the threshold. Measured, on a user-scope area holding 33 live records:

```
--about migrations --current               →   count: 33, returned: 0,  truncated: true
--about migrations --current --limit 100   →   count: 33, returned: 33, truncated: false
```

Both exit 0 and both look like answers; the first has dropped every `origin.repo`
and every facet tag, which is the whole aggregate.

**One call means one limit for both logs**: `--scope both` pools the two logs and
sorts the pool by id before the limit is applied. What stops the limit being spent
on the wrong scope here is rules 6 and 7 — this repository's log holds exactly one
live preference per area — so 199 of the 200 are still the adoptions rule 13
needs. **Do not carry this read's shape to a pair where both scopes grow.**
`truncated: true` means the *union* was cut, oldest first, so read the `scope` on
the records rather than assuming this repository's own came back inside the bound.
And if `truncated` is ever `true` here, raise the limit rather than reporting what
came back: an aggregate computed off a slice is wrong in the direction nobody
checks.

A tag ending in `/` matches by path prefix, so an area recorded as `tools/db/` is
also reached by `--about tools/`.

#### Compute the aggregate, per area

The records that came back with `scope: user` are the adoptions; the one with
`scope: repo` is this repository's own live answer, and it is what the rest of the
run checks the repository against. Group the adoptions, in this thread, out of
three fields each record already carries — `title` for what was chosen,
`origin.repo` for where, and the `service/*` entry in `about` for what kind of
thing that repository is. Those three are exactly what
`--fields title,about,origin` returns and the whole of what the aggregate is
computed from, which is how step 5 reads it back; the read above carries no
projection because the repository-scope record is read for what it displaced and
not only for its title:

- **How many repositories** — distinct `origin.repo`, **not** the record count.
  A repository that recorded preferences in two areas appears in both areas' reads
  and is one repository in each.
- **Which choice, when they disagree.** Adoptions in one area do not have to
  agree, and when they do not, that is the finding rather than a fault: four
  repositories on Goose and one on Atlas is a live answer plus an outlier, and
  `areas` naming whichever landed last as `live` says nothing about which is which.
  Group by what was chosen and report the split.
- **Which kinds of service** — the `service/*` tag on each record, computed here
  because comma-separated `--about` is a union and "Goose in API services" has no
  query.
- **A record with no `origin.repo` came from no repository** — it was written
  straight at user scope rather than promoted, and `promote` is the only thing that
  stamps provenance. Count it as an opinion on the record and not as an adoption,
  and say so rather than filing it under an invented repository.

Close the step by saying in one line what came back, including nothing — a filter
that ran and found nothing is a different thing from a step that was skipped:

> En este repo hay `<n>` preferencias vivas en `<m>` áreas. A nivel usuario, `<k>`
> repos tuyos ya adoptaron algo en esas áreas:

and then the aggregate, one line per area, because a number nobody sees is a
number nobody could have corrected:

> - `migrations` — Goose en 4 repos (3 `api`, 1 `worker`), Atlas en 1 (`cli`)
> - `logging` — zerolog en 5 repos
>
> Voy a mirar este repo contra eso.

or, on the empty branch:

> No hay ninguna preferencia guardada todavía, ni en este repo ni a nivel usuario.
> Entonces esta corrida es de propuestas: miro qué eligió el repo y te pregunto
> cuáles de esas elecciones son tuyas.

`<m>` is `count` minus the `service/*` rows, which are facets by the paragraph
above. **`<n>` is not `count` either** — take it from the per-area queries you just
ran, counting the *distinct record ids* they returned, because a preference
carrying two tags comes back in two of those queries and is still one preference.
`<k>` is the distinct repositories across the user-scope reads, by the aggregate
above, and deliberately not a number of records: repositories is what the user
asked to know.

### 2 — Send the repository to `explore`, in the shape step 1 decided

The reading is delegated, which is what makes hard rule 2 free: what comes back is
`findings` with `path:line` evidence and `gaps`, and the manifests themselves never
arrive in this thread to tempt anybody to write down what they say.

Use only the input block `agents/explore.md` declares — `topic` and `repo_root` are
required, `paths_hint`, `scope`, `budget_hint` and `prior_findings` are optional,
and there is no other field to invent.

**Whatever the shape, the first pass also asks what kind of thing this repository
is**, because rule 9 needs a `service/<kind>/` facet backed by evidence. Append it
to that pass's `topic` rather than launching a pass of its own — it is one
finding off the entrypoints and the manifest, and it does not deserve a subagent:

```
Also: what kind of thing is this repository — an HTTP API, a background worker, a CLI, a frontend, a library, something else? Answer from its entrypoints and how it is started, and say so as a gap if the tree does not settle it.
```

The facets already in the log are the vocabulary here, exactly as areas are for
rule 8, and step 1 read them for free from the `service/*` rows. Put them in the
`topic` when there are any — *the kinds already in use are `api`, `worker`, `cli`*
— so the pass reaches for an existing one before describing a new one. A gap here
is an honest outcome and step 4 is where it gets settled or recorded as unknown.

**With preferences on the record — two passes.**

The first checks the live ones against the repository:

```
topic: Does this repository follow these recorded preferences, and specifically where does it not? <one line per live preference, its title and the area it is filed under>
repo_root: <absolute path>
scope: code
paths_hint: <the manifests and the directories the areas name — a path-prefix area like `tools/db/` is already the hint>
budget_hint: <about 8, the default, is right when there are a handful of preferences; raise it toward 15 for a dozen>
```

**Do not hand the live preferences in as `prior_findings`.** That field revalidates
an earlier run's findings by opening each one's anchor, and a `preference` carries
no anchor, so every one would come back `could_not_check`. The preferences belong
in `topic`, as the question.

The second sweeps for what is missing, and it is deliberately cheap:

```
topic: Which choices does this repository make that nobody has recorded an opinion about — a library, a tool or a pattern picked where a real alternative existed? Name the choice and where it shows, not the version.
repo_root: <absolute path>
scope: both
budget_hint: 5
```

Small on purpose: this pass exists to notice a gap, not to inventory the
repository.

**With nothing on the record — one pass, in detail.** When step 1 found no
preference in either scope, read
[nothing on the record](references/nothing-on-the-record.md) now: its first part is
this branch's single pass, with its `topic` and `budget_hint`.

Whatever the shape, its `gaps` are kept as gaps. "I could not establish which HTTP
client this uses" is information, and rounding it into a confident sentence is how
this skill would start producing the thing it exists to replace.

### 3 — Reduce what came back to divergence

The subagent returns findings about the repository. The user gets none of that
directly. **What reaches them is the disagreement**, and this step is where the
findings become one.

**On the empty branch only the second half of this step applies**: skip to sorting
what the pass found, and read
[nothing on the record](references/nothing-on-the-record.md) now for its second
part.

Sort every live preference into exactly one of three:

- **Obeyed.** The repository does what the preference says. **This produces a
  record and almost no attention.** Which record depends on where the preference
  already lives, by rule 6:
  - The live preference came from **this repository's own log** — nothing is
    written; a second one would be the same fact with a second id.
  - The live preference came from **user scope only** — this is an **adoption**,
    and it is written in step 5, because that this repository acts on it is a fact
    neither log had.

  Either way it is not a round. The adoptions go up as one batched line in step 4.
- **Diverged.** The repository does something else, with a `path:line` saying
  where. This is the material, and the divergence is stated as the two things it
  is made of — what the preference says, and what the repository does — never as a
  verdict about which is right.
- **Could not tell.** The pass did not establish it. This goes to the user as a
  gap, plainly labelled, and **never as a divergence** — "I did not find it" and
  "it is not there" are different claims and only the first one is yours.

**Then the pile the aggregate makes possible: the odd one out.** A repository that
diverges from four repositories' worth of adoptions and agrees with one is a
different fact from one that diverges from a single preference record. It is
stated as the distribution and asked as a question, never as a correction — the
outlier is sometimes the constraint of this service and sometimes the drift, and
the user is the one who knows which:

> Acá usás Atlas. En tus otros 4 repos, Goose — incluidos los 2 `api`, que es lo
> que este también es. ¿Es una decisión de este servicio, o quedó así?

Then sort what the sweep found — or, on the empty branch, everything the detailed
pass found. **Not every gap is a preference worth writing.** The test is whether a
real alternative existed and somebody picked between them: a repository that uses
`pytest` where `unittest` was right there made a choice; a repository whose files
end in `.py` did not. That test is a judgment and not a rule — when a candidate
sits on the line, it goes to the user as a *question* about whether they have an
opinion, not as a proposal they have to reject.

Two things are dropped here regardless of which pile they landed in:

- **Anything the manifests answer.** "This repository pins GORM v1.25" is a row of
  an inventory already in the tree; what survives is "this repository uses an ORM
  where generated queries were an option", which is a choice somebody made.
- **Anything already recorded in this repository's own log**, since two ids for one
  fact in one log is the thing being avoided. **A preference recorded only at user
  scope is not recorded here**, and dropping it is exactly the silence rule 6
  replaces: the test is which log holds it, not whether the answer is known.

### 4 — Put the divergence in front of the user

Open with one line of arithmetic, so they can see what was checked without being
shown it:

> Miré 7 preferencias contra el repo. 5 las cumple. Te traigo las 2 que no, y 1
> que no pude verificar.

Then, in one line and before the divergences, the adoptions and the facet — the
two things this round writes that nobody has to think about, put where they can be
corrected in passing rather than approved one at a time:

> De las 5 que cumple, 4 están sólo en tu log de usuario, así que las anoto acá
> como adopciones de este repo. Lo leí como `service/api/` — `cmd/server/main.go:12`.
> ¿Va así, o alguna de las 4 tiene acá una razón distinta a la que ya tenías?

**The four are named, not just counted**, or the user is approving a number. **The
facet rides along with its evidence**, because it is the tag every future count is
taken through. And **it asks for the exception**, not for permission, so that
silence means yes.

If the pass returned the service kind as a gap, ask it straight instead — and if
the user does not know either, it is an `open-question` in step 5 and this
repository's preferences are written with no facet at all. A facet guessed to
avoid an awkward line is a wrong row in every aggregate taken afterwards.

Then the divergences, one each, as the two halves and the evidence:

> **`persistence`** — la preferencia dice *acceso a datos con consultas generadas,
> no ORM*. El repo usa GORM en `internal/store/user.go:12-40` y en otros cuatro
> lugares. ¿Cambió la preferencia, o esto es deuda que ya conocés?

That question is asked in exactly that form, because a divergence has two honest
endings and they produce opposite records. **The preference changed** — a new
`preference` supersedes the old one, and which log the old one lives in decides
whether an edge can be drawn at all, which step 5 settles. **The repository is
behind** — the preference stands, nothing is written, and what that leaves is work,
which is `plan`'s to open and never this skill's.

The gaps go in the same round, labelled as gaps and not folded in with the
divergences.

**On the empty branch, nothing above applies except the facet**: read
[nothing on the record](references/nothing-on-the-record.md) now for its third
part, which says how the facet is asked and how the choices are presented as
proposals instead.

Ask the discrete parts in **one** `AskUserQuestion` call — one call for the round,
not one per divergence — and ask the open part in words, because multiple choice
cannot carry "the third one is wrong for a reason you did not list" and it cannot
carry an area nobody looked at:

> Y decime qué falta: alguna elección tuya que no esté acá, o algo que anoté mal.

**What the user does not say, nothing writes.** A divergence they did not answer
is not a preference and not a question they can be assumed to have settled.

**The adoptions are the one exception, and it is narrow.** Silence on the batched
line writes them, because an adoption asserts nothing the user has not already
said: the preference is theirs and the pass found the repository obeying it with
evidence. A divergence asks them to choose between two things that disagree, and
nobody's silence answers that. **The facet is not covered by this exception**, by
rule 9 — it is a claim about the repository the user has not made anywhere, so an
unanswered facet is a gap and an `open-question`, never a default.

### 5 — Write what the user settled

One record per preference, never one record per conversation. Everything on the
record is in English, whatever language the round was held in.

Before the first write, settle the tags. Hard rule 8 proposes them from the log
itself, because nothing in the CLI validates a tag's content. Look in two places,
in this order, and stop at the first that fits:

**The areas that already answer for preferences** — step 1's own
`areas --kind preference` rows, already in hand, no new call. Reusing
`persistence` because a preference is already filed under it is what keeps two
writers from keying one question as `persistence` and `database`.

**Only when none of those fits**, the wider vocabulary — the areas the log's
*other* choice-shaped records use:

```bash
env -u AI_KIT_PLAN memory areas --kind decision,adr
```

`--kind decision,adr` and not an unbounded call: it **cannot return a
`preference` at all**, so it is a read of tag *names* and not of preferences, and
it is where a choice-shaped tag actually lives — a tag that has only ever appeared
on an `assumption` or an `open-question` is not vocabulary for a choice.

`areas` takes exactly three flags — `--dir`, `--kind`, `--plan` — so there is no
limit flag to reach for. Read the rows that name the surface this preference is
about and leave the rest, and put that handful in front of the user rather than
the whole enumeration.

Then propose the closest existing tag, name it to the user, and coin a new one
only when they say so in words.

```bash
env -u AI_KIT_PLAN memory add --kind preference \
  --title "<the choice, stated as a choice: 'Generated queries over an ORM for data access'>" \
  --body "<why this one, and what it displaced. The reasoning is the record: an
alternative that was considered and rejected, the cost accepted, the constraint
that decided it. No version, no package name as a fact — the manifests hold those
and hold them correctly.>" \
  --about <area>,service/<kind>/,<path-prefix>/
```

Six things about that write carry the weight:

**No `--plan`, by hard rule 3, and `env -u AI_KIT_PLAN` in front of it.** An
exported variable would turn the write into a plan-stamped record that drops out of
every tree but one, in a log that cannot take it back, with nothing in the output
saying anything went wrong.

**Then check it landed clean.** `add` prints the whole record, so this costs
nothing but reading one field: `origin.plan` must be **absent** from the output.
If it is there, the record is already on disk and cannot be edited — say so, write
the plan-less one, and supersede the stamped record with it.

**The first `--about` is the area.** `areas` reports `key: true` for whichever tag
came first and enforces nothing, so the position is a convention this skill keeps.
Put the area first, the service facet second and the path prefixes after them.

**The facet goes on every preference this skill writes**, by rule 9 — adoptions
and first-time preferences alike, on the empty branch as much as any other. A
preference written without it is invisible to every count taken by kind of
service, silently and forever. The one case where it is legitimately absent is the
one step 4 names: nobody could say what this repository is, and an
`open-question` was written instead.

**The title is the index.** Kind plus title in chronological order is how these get
read months later, so state the choice, not the topic: "Generated queries over an
ORM for data access", not "Notes on persistence".

**The body is the half that has nowhere else to live.** A body that restates the
title has recorded nothing. What was rejected and why is usually the sentence a
later reader actually needed.

#### When it is an adoption

Same command, same kind, same flags. What is different is the guard in front of it
and what the body is for.

**The guard, from step 1 and with no new call.** Write the adoption only when that
area's live record in this repository's log is absent — `count: 0` from the
repo-scope query, or no row for that area at all. If it is there, rule 6 stops a
second one and the count goes on meaning repositories. Say that out loud in a
clause rather than skipping silently, or the second run looks like a run that did
nothing.

**The body says what is true *here*.** Restating why the user likes the tool
copies a sentence already in the user log. What belongs here is the constraint of
this service that made it fit, what it replaced in this repository, what it costs
in this one. And when there is genuinely nothing local to say — the ordinary case —
say that, in those words:

```bash
env -u AI_KIT_PLAN memory add --kind preference \
  --title "Goose for schema migrations" \
  --body "Adopted here from the user-scope preference with no local reason to
decide differently; the constraints that chose it there hold in this service too.
Recorded so this repository's own log answers for the area rather than deferring
to a log the next reader may not have." \
  --about migrations,service/api/
```

A body like that means *asked, and there was none* rather than *nobody asked*, and
only that stops the next run from re-opening it.

**No edge to the user-scope preference.** Nothing refuses one: an edge from a
repository record to an id that exists only in the user log is accepted at exit 0,
and `memory validate` answers `ok: true`, so it asserts a relation nothing on this
side ever checks. The join between an adoption and the opinion it adopts is the
area tag, which both carry.

#### When it replaces one that is already there

When the user settled that the preference changed and the one it replaces is in
this repository's log, or the area's `live` is `null`, read
[when the preference changed](references/preference-changed.md) now: two separate
commands, an `add` and a `supersedes` `link`, with nothing captured between them.

#### When what it diverges from lives only at user scope

When the preference the repository diverges from came from user scope, read
[when the preference changed](references/preference-changed.md) now: the
`supersedes` is written here and points here, or it is not written.

#### When a preference stops being true and nothing replaces it

When the user says a preference no longer holds and names no successor, read
[open questions](references/open-questions.md) now: no edge is written, and an
`open-question` records it.

#### The probes nobody could answer

When the user could not settle an area, read
[open questions](references/open-questions.md) now: it is an `open-question`, not
a guessed preference.

#### When nobody could say what kind of thing this repository is

When nobody could say what kind of thing this repository is, read
[open questions](references/open-questions.md) now, before writing that run's
preferences.

#### Confirm what landed

```bash
env -u AI_KIT_PLAN memory areas --kind preference
env -u AI_KIT_PLAN memory query --kind preference --about <each area you wrote to> --current
```

**These two carry the same filter as each other and as step 1's**, because a
confirmation narrower than the read that set the baseline reports on records nobody
looked at. Both are **repository-scope** on purpose: rule 6 caps this log at one
live preference per area, so `count: 1` is a real invariant here and would be false
by design at user scope. What the user log holds is checked in step 6, after
promotion, where the number to check is a distribution rather than a one.

What has to be true is one live answer per area you touched — `count: 1` from the
query, and the id you just wrote sitting in that area's `live`. `count: 2` is the
edge you did not write. The *old* id in `live` is the edge drawn backwards, from
the record being replaced to its replacement. Nothing already written is ever
edited, so the fix in both cases is another record or another edge, and it is said
out loud rather than quietly appended.

**Then check the facet, on the records themselves and not on `areas`**, whose
`service/<kind>/` row proves only that *something* carries it. Every preference
this run wrote carries it, in second position, spelled the way the log already
spells it — `service/api/` and `service/apis/` are two facets and split every count
taken afterwards. Read it on the `about` array of each record the query returned;
this is the last moment it can be read, because the log is append-only.

Then say what landed, in words: how many preferences, how many of them adoptions,
in which areas, under which facet, and that the log is append-only so this is not a
write anybody takes back.

### 6 — Offer to carry them up, and stop

A preference that only exists in this repository's log dies with this repository.
The user log is where one outlives it — and moving it there is the user's act, by
hard rule 10.

**Promotion is also the only thing that makes an adoption countable**: `promote`
stamps the origin repository onto each copy it writes, as
`origin: {"repo": "repoA", "repo_id": "/…/repoA"}`, and nothing else does. A record
written straight at user scope with `add --scope user` comes back `origin: {}` — an
opinion with no repository behind it, which step 1 counts as an opinion and not as
an adoption. So this skill never writes at user scope directly, and an adoption the
user declines to promote is a real record in this repository's log that no
aggregate will ever see. Say that when you ask, in a clause, so the choice is the
one they think they are making.

Show what it would do before asking, rather than describing it:

```bash
env -u AI_KIT_PLAN memory promote --kind preference --to user --dry-run
```

`--dry-run` writes nothing at all — not the records, not the edges, not the
destination directory — and reports the same shape it would otherwise, plus
`dry_run: true`. Read three fields out of it with the user:

- **`promoted`** — the ids that would travel. `--kind preference` selects **every**
  preference in this repository's log, the retired ones as well as the live ones,
  which is what you want: a preference that arrived without the one it replaced
  would arrive as an assertion.
- **`edges_copied`** — the `supersedes` edges that travel with them. This is what
  keeps the user log's answer single rather than double.
- **`border`** and **`edges_skipped`** — what the walk stopped at. The reach is one
  hop from the named set and never the transitive closure, and it is about the
  destination rather than about this run, so a record some earlier promotion left
  half-connected is reported here too.

Then ask, once, and run it without `--dry-run` only on a yes:

> Estas `<n>` preferencias pueden subir a tu log de usuario, donde sobreviven a
> este repo y — esto es lo que cambia el conteo — quedan contadas: recién ahí este
> repo aparece en «Goose en 4 repos». Lo que no sube no lo ve ningún resumen.
> ¿Las subo? Si preferís sólo algunas, decime cuáles y las mando por id.

`--ids` and `--kind` are a union, so a subset goes up by id — and one hop still
applies: naming only the live record of a superseded pair carries the record it
replaced along with it, because the edge joins them.

Two refusals, so neither surprises you mid-turn. `--kind` takes one of `adr`,
`dead-end`, `postmortem`, `preference` and refuses anything else with
`kind_not_promotable` at exit 1. `--to repo` is refused outright with
`target_removed` — only `--to user` crosses logs.

That the edge travels is what keeps the aggregate honest for a repository that
changed its mind: both records and the `supersedes` arrive, and `--current` at the
destination resolves to the one live answer per repository that step 1's aggregate
counts.

**Then read the aggregate back, once, and show it.** It is step 1's read narrowed
to what the aggregate is made of, and it lets the user see what the promotion did:

```bash
env -u AI_KIT_PLAN memory query --scope user --kind preference --about "<each area you promoted into>" --current --limit 200 --fields title,about,origin
```

> `migrations` — Goose ahora en 5 repos (4 `api`, 1 `worker`). Este entró como el
> quinto.

**`--scope user` here and not `both`**: what this run just promoted is in the user
log already, and reading this repository's own copy beside it would count one
adoption out of two logs. **`--fields title,about,origin` is the whole of what the
aggregate is computed from**, so every body stays out of the thread. It does not
move the count at which `query` withholds, which is why `--limit` is still here:
this is the read most likely to cross the threshold. Distinct `origin.repo`,
grouped by facet, per rule 13. A second promotion run is safe: ids already at the
destination come back under `already_present` rather than being written twice, so
the count does not move when nothing new adopted.

Then stop. If the run turned up work — a divergence the user confirmed is debt, an
area nobody could settle — name it in one line and leave the next move to them.
Turning it into an objective is `plan`'s job, invoked by them.

## Key principles

- **Read the record first, look at the repository second**, or the status quo gets recorded as a decision.
- **The manifests keep the inventory; the log keeps the reasons**, because a version in a record expires unnoticed.
- **Divergence is what costs attention; adoption is what gets recorded**: one is a round, the other a record.
- **The count is read, never written**; the facet is written, because no surface can say what kind of thing a repository is.
- **One adoption per repository per area**, or the number counts runs of this skill.
- **A proposal is named as a proposal**, or the repository's habits get laundered into somebody's preferences.
- **No plan, no sentinel**: these records belong to the repository, and plan-bounded reads return them anyway.
- **One live answer per area in this repository's log, and the edge is what makes it one**; at user scope the multiplicity is the aggregate.
- **What nobody knew is recorded as unknown**, because an invented reason is indistinguishable from a real one.
- **It records and stops.** Promotion is offered, work is named in a line, and what happens next belongs to the user.
