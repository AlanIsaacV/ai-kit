---
name: debug
description: "Narrow a symptom — something is wrong and nobody knows why — to a stated cause with evidence, one hypothesis at a time, then hand it to `plan`; it never fixes anything or modifies the repository. Use when what arrived is a failure rather than a request: a failing test, a panic, a 500, wrong output, a performance regression, a production incident, or a fix that did not work. Not for a cause already established — that is `plan`, then `work`. Triggers on: 'esto está roto', 'se rompió', 'por qué falla', 'investigá este bug', 'el test falla', 'esto tira error', 'no entiendo por qué pasa', 'dejó de andar', 'hay un incidente en prod', 'el fix no funcionó', 'why is this failing', 'this used to work', 'debug this', 'find the root cause'."
---

# debug

Read [the host runtime](references/runtime.md) first for tool invocation,
delegation, repository paths and the memory prerequisite.

Turn a symptom into a stated cause, with the evidence that established it, and
stop there. What happens next — one objective or a tree of them — is `plan`'s
decision, taken in the same conversation, from what this skill hands it.

A symptom cannot be reasoned forward from: forced through `plan`, it gets frozen
criteria written against a cause nobody established, so this route narrows
first. There is no "debug objective": a fix objective has the ordinary shape, so
this skill authors none — it investigates and hands its finding to the skill that
sizes it.

## Hard rules

1. **One hypothesis at a time, tested by one single-variable experiment.** Two
   changes in one probe produce an outcome that names neither of them.
2. **A failed hypothesis produces a new hypothesis, never a second attempt
   stacked on the first.** The failure is information: form the next hypothesis
   *from* it, because a theory piled on an unretracted one leaves half-tested
   claims nobody can tell apart.
3. **"I don't know" is a valid outcome and it is a result, not a failure.** It
   is only allowed to be said with what was ruled out and what would settle it.
   A confident wrong cause costs far more, because everything built on it is
   built wrong and looks right.
4. **Three failed hypotheses ends the investigation.** Stop and invoke `plan`
   with what you have: by the third miss the problem is almost never one more
   theory away but a design problem, which is work to be planned rather than
   debugged. The fourth guess is not this skill's to make. The three are attempts
   to explain the symptom. A deeper "why" tried in step 8, once the symptom is
   already explained, is not one of them: a miss there ends the descent by that
   step's own limit and leaves this count where it was.
5. **Never state a cause without its evidence and that evidence's fidelity.** The
   cause, what you observed, where, and how strongly — `real-dependency`,
   `integration` or `code-read` — travel together or not at all, because `plan`
   writes criteria on top of it and needs to know whether anybody actually saw it
   happen.
6. **Never modify the repository under investigation.** Not code, not tests, not
   a temporary log line you mean to take out afterwards. You read it, you run
   what it already has, you query its logs and traces, and anything you need to
   write goes to scratch outside it: an obligation to revert breaks the one time
   it matters, when a session cut short leaves somebody else's repo dirty. When
   confirming a hypothesis would require touching the repo, that is itself a
   hypothesis for `plan`, and the fidelity stays `code-read` with that said out
   loud. **The loop's own append-only log is the single exception**: it belongs
   to the repo the loop is running in, not to the repo under investigation, and
   the next section keeps the two apart.
7. **Never write an `objective` record, and never decide how big the work is.**
   Sizing is a five-part test that lives in `plan` and runs there with the user;
   a cause implying a long sequence of work produces a tree there, and there is no
   ceiling you are allowed to put on it here.
8. **A library version, an SDK shape or a provider API is resolved, never
   recalled.** Your training data lags releases. Look it up — `context7` if
   available, otherwise the pinned source in the dependency tree, otherwise the
   web — and cite what you used in the hypothesis you write down.
9. **Conversation in the user's language; everything written to disk in
   English.**

## The memory log

State lives in an append-only log, read and written only through the `memory`
CLI. Never edit the log by hand.

**Every `memory` call in this skill passes `--dir`, and it points at the repo the
loop is running in** — the one whose `.ai-kit/` holds the log, where `plan` writes
its drafts under `.ai-kit/plans/` and `work` reads them. It is usually also the
repo under investigation, but this skill can be pointed at somebody else's
checkout, so the difference is settled once, here, rather than per command.

Derive it, before anything has had a chance to change directory, rather than ask
for it or type it from memory:

```bash
git -C "<the path the user named, or the session's cwd>" rev-parse --show-toplevel
```

Do not walk upward for `plans/` or `.ai-kit/` instead: nothing has to exist
first, since the `memory` CLI creates `.ai-kit/` on the first command that
resolves a location, read or write.

Run it and handle what it prints as
`references/procedures/resolving-the-target-repository.md` says: written bare,
empty output stops the skill, and never a `memory` call with `--dir` empty. Of
that section's two flags this skill carries `--dir` alone, naming the loop repo.
No block here captures one command's output for a later command, by
`references/procedures/shell-discipline.md`.

When the derivation prints nothing, say so and ask, rather than proceeding:

> No puedo resolver el repo del loop desde `<the path>` — o no existe, o no está
> dentro de un repositorio git. Decime la ruta absoluta del repo donde estás
> llevando los objetivos y sigo desde ahí.

Then take the answer, confirm the path printed, and use it.

An empty `--dir` resolves the log from the current directory, so a `cd` into the
repo under investigation, or step 4's bisect clone in scratch, would leave an
`.ai-kit/` — even on a `query` — in a tree hard rule 6 promises never to touch.

`<loop-repo>` in the commands below is the placeholder for that path — the same
notation as `<tree-slug>` and `<area>`, never a `$VAR` — substituted into every
command. Leave its brackets unquoted: `--dir "<loop-repo>"` parses, so the
command runs unsubstituted, while a bare `<loop-repo>` fails as a redirect.

`memory kinds` lists every valid record kind and edge type. The kind this skill
writes is `hypothesis`, and it is the only one it writes: a confirmed root cause
is the hypothesis whose verdict is `confirmed`, not a record of its own, so one
claim is never stored twice. A rejected hypothesis is not a `dead-end` either;
that kind means an approach abandoned during implementation.

## Steps

### 1 — Get the symptom stated, and read what the log already ruled out

A symptom is not a diagnosis and it is not a feeling. Restate it as something
observable, in one line, and put it back to the user for correction before
anything else:

> Lo que veo es: **esperábamos X, pasa Y**, en `<dónde>`, desde `<cuándo>`,
> `<siempre / a veces>`. ¿Es eso, o me está faltando algo?

Four things make the difference between an investigation and a wander: what was
expected, what happened instead, where it is observable, and since when. Ask for
the ones you do not have — in one `AskUserQuestion` call, not four turns — and do
not interrogate for the rest.

Derive the loop repo here, by the section above, before anything else runs a
command: nothing has changed directory yet, and from step 4 onward something may
have. A derivation that comes back empty stops the skill at this line rather than
at the first write.

Then settle which **objective tree** these records belong to, because `--plan`
bounds everything you are about to read and everything you are about to write:

```bash
memory state --dir <loop-repo>
```

When an open objective already covers this surface, take its `origin.plan` —
`state` reports it as `plan` — and use that. When nothing does, which is the
ordinary case for a symptom that arrived on its own, coin one from the symptom,
kebab-case, and keep it: step 9 hands the same slug to `plan`, so the objective
it authors lands in the same tree as the investigation that produced it.

Now read the log, so nothing a previous session eliminated is eliminated again:

```bash
memory query --dir <loop-repo> --plan <tree-slug> --kind hypothesis --about <area>
memory query --dir <loop-repo> --plan <tree-slug> --kind wont-fix --about <area>
```

A `rejected` hypothesis is a branch you do not have to walk again; a `confirmed`
one on the same surface may be this bug's cause returning. A `wont-fix` on this
surface names a failure mode accepted on purpose, and the symptom may be exactly
it arriving — which makes it both a strong first hypothesis and a conversation to
have with the user rather than a bug to fix. Drop `--plan` for a slug you just
coined — nothing is written under it yet, and the areas find the earlier work
anyway. Say in one line what came back, including "nada": a filter that ran and
found nothing is different from a step that was skipped.

On a trii repository, read sentrii in this thread beside the two reads above, by
`references/procedures/reading-sentrii.md` with `<repo_root>` = the repository
under investigation, not `<loop-repo>`. Weigh what it answers like the hypotheses
and `wont-fix` above — a cause it recorded on this surface is a strong first
hypothesis or a branch already walked — and name it in the same one line.

#### When `plan` invoked you

When `plan` routed here holding the symptom, the tree slug and what `explore`
established, read [invoked from `plan`](references/from-plan.md) now: it takes all
three as given and skips the readback above, and the log read still runs.

### 2 — Read the failure whole, then reproduce what can be reproduced

Read the *entire* error — every frame, the wrapped causes, the error code, the
surrounding log lines with their timestamps. The top frame is usually where the
failure surfaced rather than where it came from.

Then find out how reliably you can make it happen: on demand, sometimes, or only
in production. That answer is not a gate. **A repro test is not required to
proceed**: a bug a test would have caught was already caught, and real bugs
arrive from running systems. What a reliable repro buys is *fidelity*, which is
why fidelity is recorded on every hypothesis rather than required of it.

What "reproduce" means here is bounded by hard rule 6: run the suite that
already exists, run the binary, issue a request against the running system, query
the logs and traces, diff two environments' configuration. It does not mean
writing a test, and it does not mean adding a log line to find out what is in a
variable. When the only way to see the value is to make the code emit it, you
have found something for `plan` — see step 5.

### 3 — Find the boundary where the value first goes bad

A bug in a system with more than one layer hides at a boundary. Find the boundary
before investigating any single component: the question is not "what is wrong
with this function" but "where does the bad value stop being good".

Delegate the reading to the `explore` subagent rather than opening twenty files in
this thread, which would spend the context the hypothesis loop needs:

```
topic: <the diagnostic question: where does <value> come from, and what is the last place it is still correct?>
repo_root: <absolute path of the repo under investigation>
scope: code
paths_hint: <the frames from the trace, the module the symptom names>
prior_findings: <when `plan` invoked you: the findings it handed over, claim and evidence intact>
```

When `plan` invoked you, read [invoked from `plan`](references/from-plan.md) now:
it says what `explore` does with `prior_findings`. Leave the field out when the
symptom came straight from the user.

Its `findings` come back with `path:line` anchors — keep them, they are the
evidence half of every hypothesis you are about to write. Its `gaps` are as
useful: "I could not establish where this is set" is a candidate hypothesis
rather than a hole to paper over. When the first lands you at a boundary you did
not know existed, launch a second one with a narrower topic rather than widening
the first one's budget.

Then trace backward: walk the bad value from where it shows up to where it is
born. The cause is at the source, and a fix at any layer between them is a patch
over a symptom.

### 4 — Ask the history, when there is a known-good point and a check you can script

When there is a revision where the behavior was correct and a command that
decides good-or-bad by its exit code, read
[bisecting in a scratch clone](references/bisect.md) now: `git bisect` finds the
commit in log₂ steps, in a clone in scratch and never in the repository under
investigation.

### 5 — State one hypothesis, and design the experiment that could kill it

Write the claim before you test it, in one sentence, specific enough to be wrong:

> **X es la causa, porque Y. Si es eso, entonces Z tiene que ser observable.**

That last clause is the whole step: a hypothesis with no observable consequence
cannot be tested, only believed. The experiment is the smallest observation that
separates *this* claim from the others still standing — one variable, and nothing
bundled with it that changes a second thing.

Three experiment shapes are available to you, and they are exactly the three that
do not touch the repository: **run something that exists** (the suite, the
binary, a request, a query against the real system), **read something the system
already emits** (logs, traces, metrics, a database row, a config diff), or
**follow the value through the source** to the place it is set.

When the experiment you actually want is a fourth kind — add a log line, write a
failing test, instrument the boundary — you do not run it. Two honest moves are
left:

- Find the observation the system already gives you. A value you cannot print is
  often visible one layer out, in a response, a metric or an error message.
- Record the hypothesis with verdict `could-not-test` and fidelity `code-read`,
  and carry it to step 9. "Make this observable" is a real objective `plan` can
  size, far better than a probe left behind in somebody's working tree.

### 6 — Run it, then write the hypothesis down whatever it says

Write the record at the moment you learn the answer, not at the end of the
investigation: a session cut short leaves the next one nothing if the writing was
saved for a close that never came, and the rejected ones are precisely what nobody
would reconstruct.

```bash
memory add --dir <loop-repo> --plan <tree-slug> --kind hypothesis \
  --title "<the claim in one line, stated so it could be false>" \
  --body "Claim: <what you think is happening, specifically>
Tested by: <the single-variable experiment you ran>
Verdict: <confirmed | rejected | could-not-test>
Evidence: <what you actually observed — path:line, the log query and what it returned, the command and its output>
Fidelity: <real-dependency | integration | code-read>" \
  --about <area>,<path>
```

`--dir` is not optional here, and it carries the absolute path step 1 derived
rather than a variable. Step 4 may have left you standing in a bisect clone and
step 5 may have run commands inside the repo under investigation; the log this
record belongs to is neither of those, and this command and step 8's `caused_by`
link are the only ones in the skill that *write*.

All six parts are load-bearing. The **title** is the index read months later, so
"Retries reuse the pooled connection after it is closed" and not "Connection pool
hypothesis". The **claim** is what a later session compares against its own
symptom; **tested by** tells it whether the rejection still stands or was an
artifact of how it was probed; the **verdict** is one of exactly three values; the
**evidence** makes the verdict checkable by somebody who was not here; and the
**fidelity** stops all of it from being read as stronger than it is:

- **`real-dependency`** — observed in the running system: production or staging
  logs, a trace, the real database, the real queue.
- **`integration`** — reproduced locally against the real pieces, with nothing
  in the path standing in for something else.
- **`code-read`** — followed in the source and never observed. A legitimate
  outcome and a common one; it just has to say so, so `plan` writes criteria
  knowing nobody saw it happen.

**`mocked` is deliberately not on this ladder**: a cause confirmed against a mock
is confirmed against something that is not the system, and the mock's behavior is
the thing you would be diagnosing.

A `rejected` hypothesis gets the same record with the same care: it is the one a
future session most needs and most often lacks.

### 7 — Loop, or stop honestly

**Rejected** — form the next hypothesis from what the failure just told you
(rule 2) and go back to step 5. Count it: this was one.

**Three failed hypotheses** — stop, by rule 4. Say so plainly, name the three and
what each eliminated, and go to step 9 with an investigation that did not
conclude. That is a legitimate hand-off; a fourth guess is not. A
`could-not-test` does not count toward the three: nothing was eliminated and no
theory failed, so it is work for `plan` rather than a strike, and it does not buy
you an extra guess either.

**No hypothesis worth testing left** — this is rule 3's outcome and it goes to
the user in words, with the two things that make it useful:

> No llegué a la causa. Descarté `<A>`, `<B>` y `<C>` — cada una está en el log
> con la evidencia. Lo que la cerraría es `<lo que haría falta observar>`, que
> hoy no es observable sin tocar el repo.

**Confirmed** — say the cause back in one line *with its fidelity*, before
anything else happens, and say that it is the first level rather than the last:

> La causa inmediata es `<X>`. Lo confirmé `<cómo>` — fidelidad
> `<real-dependency | integration | code-read>`. Ahora miro si eso, a su vez,
> tiene una causa debajo.

Say the fidelity out loud even when it is the strong one: "confirmed" means
different things at the three levels, and the user is about to approve criteria
on top of it. Then go to step 8: a confirmed hypothesis is where the descent
starts, not where the investigation ends.

### 8 — Descend from the confirmed cause, one "why" at a time

The hypothesis step 7 just confirmed is the **proximate cause**: the first thing
that explains the symptom, and very often the symptom of something else. A
request times out because the connection pool is exhausted, and the pool is
exhausted because a retry path never returns its connection; stop at the first,
and what ships is a mitigation named as a fix, with the leak still producing the
next outage. Step 3's trace backward does not reach this: it follows a bad value
inside one cause, and the question here is the cause of a cause.

So every confirmed level gets asked two things, in this order: why the code that
causes it is written that way, and whether it is itself a symptom of something one
level down.

**Why it is written that way** is a question for the history before it is one for
theory, because the answer that most changes what happens next is "on purpose". Ask
git about the lines this level's evidence anchors — the `path:line` it cites —
and ask the loop's log about the area:

```bash
git -C <repo_root> log -L <first>,<last>:<path>
git -C <repo_root> blame -L <first>,<last> -- <path>
memory query --dir <loop-repo> --kind decision,adr,postmortem,gotcha,wont-fix --about <area>,<path> --current
```

The two `git` commands read the repository under investigation and write nothing
to it, which hard rule 6 already allows; narrowing them to the anchored lines
keeps the answer about this cause rather than about the file. The `memory` query
drops `--plan` on purpose: a decision about this code was taken under whatever
tree was open when somebody made it. And **its `--dir` is the loop repo, never the
repository under investigation**, even though the question is about that
repository's code: `memory query --dir` at a repository with no `.ai-kit/` creates
`.ai-kit/` in it — measured, on a read.

What comes back is evidence for the level below. A commit whose message says why
the code is shaped this way, a `decision` or `adr` on the area, a `wont-fix` that
accepted this failure mode — any of those says the cause is a choice, and that is
one of the places the descent stops. A commit that introduced the lines as a quick
fix, a `postmortem` that met this before, a `gotcha` about the constraint: those
are what the next "why" is formed from.

**Whether it is a symptom of something deeper** is a hypothesis like every other,
and it is held to the same standard.

**Split a compound "why" before you test it.** The first answer tends to arrive as
a mechanism — the pool is exhausted because a retry path keeps its connection,
under a burst of traffic, while a slow query holds the rest — and every "because",
"while" and "and" in it joins a claim that could be true or false on its own.
Tested whole, it tends to come back `could-not-test` and end the descent above a
part that was observable by itself. So write the "why" out and split it at each
joint into single claims: each one thing that is or is not happening, specific
enough to be wrong, carrying no "because" or "and" the others do not. Each single
claim is its own `hypothesis` record, with the six parts, written by step 6 when it
is tested. Two claims never share one record; a claim the descent ends before
testing is named in the evidence of the record that ended it, rather than written
with a verdict it did not earn.

Then order them. **The claim nearest the level above** is the one whose truth would
cause that level directly — the one that joins the rest to the chain. The others sit
beneath it: they explain it, not the level above. The level's one attempt is spent
on that nearest claim. State it by step 5 — the claim, the observable consequence,
one single-variable experiment from the three shapes that do not touch the
repository — and run it and record it by step 6, with the same six parts and step
6's command: its title and claim are the deeper claim and what it causes in the
level above, and its evidence also says what git log and blame said.

**"Nothing catches X" is never a level's claim.** A claim of the form "nothing
catches, handles or retries X" — no try/except around the write, no guard on the
value, no retry on the call — does not cause X: X happens the same with it or
without it. It goes in the evidence of the level whose claim is X, as what lets
the failure propagate. Split it off a compound "why" like any other joint, but it
is not one of the single claims the split tests, and it gets no record and no
level of its own. In step 9, a fix that only adds that handling — catch and log, a
guard, a retry — removes no level of the chain, so it is a `mitigation` when it
reduces a level and a `patch` when it reduces none, and never `root`.

When the nearest claim comes back `confirmed`, join it to the level above it:

```bash
memory link --dir <loop-repo> --type caused_by --from <proximate-hypothesis-id> --to <deeper-hypothesis-id>
```

The edge runs from the shallower record to the deeper one, read as "this is
caused by that" — the same direction `plan`'s objective will point at the level it
attacks, so the whole chain is walked one way. On the first step down the
proximate cause is the `--from`; on every step after it, the level you just
confirmed takes that place. Say each confirmed level back the way step 7 says the
first one, with its fidelity: the user is about to choose between fixes that
attack different levels. The claims that sat beneath it are where the next "why"
starts: order them again against the level just confirmed, and spend that level's
one attempt on the nearest.

**One attempt per level.** The attempt is the nearest claim's test. When it comes
back `rejected`, the descent ends at the last confirmed level. Write its record
anyway, with the same care as any rejected hypothesis, and do not link it:
`caused_by` joins causes, and a rejected claim is not one. Rule 2 does not send you
back for another guess at this level — stopping stacks nothing — and rule 4 does
not count the miss, because the symptom is already explained. The limit is there
because the descent spends the same context the handoff needs.

**When the attempt comes back `could-not-test`, and only then,** read
[the conditional level](references/conditional-level.md) now: the claims beneath
it are tested before the descent ends, and those confirmed form the conditional
level.

Before forming the next "why", check whether there should be one. **The descent
stops at the first of three things:**

- **The next "why" no longer changes what would be built.** If fixing the deeper
  cause would be the same change as fixing the level you have, the deeper level
  adds a record and no option. Stop at the level whose fix is the one that would
  ship.
- **It reaches a deliberate decision.** When the history said this code is the way
  it is on purpose, going below it is arguing with a choice somebody made, and that
  is a conversation with the user rather than an investigation. Stop at that level
  and name the commit or record that makes it deliberate.
- **It leaves the system.** When the next "why" is about people, process or a
  provider — why nobody reviewed it, why the team ships on Fridays, why the
  provider throttles — no experiment this skill may run can test it and nothing
  built in this repository fixes it. Stop at the last level that is inside the
  system.

What the descent leaves behind is **the chain**: the confirmed levels in order
from the proximate cause down to the deepest confirmed cause, each a `hypothesis`
record joined to the next by `caused_by`. When the attempt below the deepest of them
came back `could-not-test`, it also leaves **the conditional level**: its confirmed
claims, the untestable record they sit under, and the observation that would join
them. Then write down **the candidate fixes** against the chain — every fix the
investigation surfaced, the cheap ones included, each placed in a layer by step 9's
definitions on the chain alone, and each fix that removes a claim of the
conditional level marked with what would make it root — and go to step 9.

### 9 — Hand the finding to `plan`

The investigation ends here and the authoring starts, in this same conversation.
**Invoke the `plan` skill** — the Skill tool, skill `plan`, or `ai-kit:plan`
where the plugin namespace is in play — and give it what it needs to write
against:

```
the symptom, as step 1 stated it
the finding: a confirmed cause, or "no confirmed cause", or "nothing is broken",
  stated as plainly as that
the chain: the confirmed levels in order, from the proximate cause (the hypothesis
  first confirmed) down to the deepest confirmed cause — each level with its
  hypothesis record id, its claim and its fidelity — and which of step 8's stops
  ended the descent
the conditional levels: none, or the one step 8 recorded beneath a could-not-test
  record — each of its claims with its hypothesis record id, its claim and its
  fidelity, the could-not-test record it sits under, and the observation that
  would join it to the chain
the candidate fixes: each with its layer (root, mitigation or patch) computed on
  the confirmed chain alone, the chain level it attacks (for a patch, the
  proximate cause, the top of the chain), what it removes (a level, or none),
  what it leaves alive, and "would be root if: <observation>" — the observation
  that would join the conditional level it removes a claim of, or none
the hypotheses that were rejected, with what each one eliminated
the tree slug the hypotheses were written under
the areas and paths the investigation touched
```

**All three findings go through this block, and none of them is a degenerate
input**: which of them this was is the first line `plan` needs.

**A fix's layer is defined by what it removes from the chain, not by how
thorough the fix looks.** Every candidate carries two answers that are easy to
conflate: the level it attacks, which is where its change acts and where `plan`'s
`caused_by` will point, and what it removes, which is a level or none. The layer
is read off the second, and the three layers split every fix between them with
none left over:

- **`root`** removes the deepest confirmed level. Nothing in the chain below it is
  left to produce the symptom again.
- **`mitigation`** reduces a level — any level, the deepest included — or removes
  a level above the deepest, and leaves the deepest confirmed level alive. The
  symptom gets rarer, smaller or quieter; the cause underneath keeps producing it.
- **`patch`** removes and reduces no level. It handles the symptom — a retry, a
  guard, a clearer error — and leaves every cause in the chain alive; the level it
  attacks is the proximate cause, the top of the chain, because that is where the
  symptom surfaces.

Ask it of every candidate in this order: does it remove the deepest confirmed
level? Then it is `root`. If not, does it remove or reduce any level? Then it is
`mitigation`, whichever level it attacks. If neither, it is `patch`. A fix that
attacks the deepest level and only reduces it is a mitigation, however deep it
reaches; a fix that removes the proximate cause of a two-level chain is a
mitigation, whatever it is called in the conversation that proposed it; and a fix
that only makes the failure survivable removes and reduces nothing, however much
code it takes. That includes a fix that only adds the handling step 8 keeps out of
every level's claim — catching, logging or retrying the failure: it removes no
level, so it is never `root`. Naming that wrongly is how a mitigation ships as the
fix and the deeper cause is forgotten. `plan` presents these candidates to the
user as its options, grouped by layer; which fix gets built is decided there, with
them, and not here.

When a candidate removes a claim of the conditional level, read
[the conditional level](references/conditional-level.md) now: its layer stays
computed on the confirmed chain, with the observation that would make it root
beside it.

Then let it work. **How big the resulting work is, is `plan`'s decision and not
yours**: its five-part sizing test runs with the user, and a cause whose fix
implies months of restructuring produces a tree there. No ceiling here says "this
is too big for a bug": the shape of the work belongs to the thread that has to
size it.

`plan` links the objective it writes back to the hypothesis of the chain level
the chosen fix attacks with a `caused_by` edge, so the work and the investigation
are joined on disk rather than by a shared slug, and the rest of the chain is
reachable through the edges step 8 wrote. It writes that edge; you write no
`objective` record and no state edge at all.

When the finding is "no confirmed cause" or "nothing is broken", read
[handing over without a cause](references/no-cause-handoff.md) now: it hands over
the same way, and no exit from this step skips the handoff.

## Key principles

- **The cause is the deliverable** — a stated cause with its evidence and that
  evidence's fidelity, not a fix or a theory.
- **A rejected hypothesis is worth writing down**: it is what a later session most
  often lacks.
- **Fidelity is stated, never assumed**: "confirmed" means three different things.
- **The repository under investigation is never touched.**
- **One variable, or the answer names nothing.**
- **"I don't know" beats a confident wrong cause.**
- **Sizing belongs to `plan`**, not to the thread that spent its context finding
  the cause.
