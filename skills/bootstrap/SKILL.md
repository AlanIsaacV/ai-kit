---
name: bootstrap
description: "Write a repository's `README.md` and `CLAUDE.md` for a newcomer, human or agent, from what the repository declares, only with the user's agreement; also for another repository. Use when a repository lacks a README or CLAUDE.md, needs documenting so an agent can orient in it, or its README's list of parts is out of date. Triggers on: 'este repo no tiene readme', 'generá el CLAUDE.md', 'documentá este repo', 'dejalo listo para que un agente lo entienda', 'onboardeá este repo', 'el readme no lista todo lo que hay', 'bootstrap this repo', 'write a README for this repository', 'set up a CLAUDE.md', 'document this repo for agents', 'the README's structure section is out of date'. Not for explaining how the code works — use `ask`. Only the user invokes it; plan, work and debug never do."
---

# bootstrap

Read [the host runtime](references/runtime.md) first for tool invocation,
delegation, repository paths and the memory prerequisite.

Two files, one invocation, for a repository this loop has never seen: a
`README.md` for whoever arrives at it, and a `CLAUDE.md` for whatever agent is
put to work in it.

One rule decides every sentence in both of them. **A sentence is written only if
it answers a question no other surface can be asked.** Where a function is
called or which struct carries the token is a question the code answers at the
moment of asking, through `ask` with a `path:line`; written into a file, the same
sentence goes unchecked for as long as the file lives. Before writing a sentence,
ask which surface could have been asked for it, and if one could, do not write
it.

What survives the test is exactly what nothing else holds: why this repository
exists and who it is for, the command somebody actually runs, the invariant no
file states, and the place where reading the code carefully leads you to the
wrong conclusion.

So this skill spends most of its effort on **finding out what the repository
declares about itself** — manifests, task runners, entrypoint conventions and
example environment files, each recorded with what it literally says and the
path it said it at. That inventory is what the README's commands are checked
against and what decides its sections: they follow the surfaces the repository
actually has, never a type it was assigned, because resolving a repository to
one type silently drops the rest of it.

Nothing here runs on its own: a human invokes it, points it at a repository, and
it produces two files and stops.

## What it takes

```
repo_root: <absolute path of the repository to bootstrap, or the path the user named in words>
```

That is the only input. Everything else — what the repository is, what it
declares, whether it already has a README — is read in step 1 and step 2, and the
four things that cannot be read are asked once in step 3.

## Hard rules

1. **Read-only over the target repository except for exactly three writes.**
   `README.md`, `CLAUDE.md`, and records appended through the `memory` CLI. That
   is the whole list. No new directories beyond the `.ai-kit/` that the first
   `memory` command creates, no `docs/`, no scratch file "just to hold the
   inventory",
   no reformatting a file you happened to read, no fixing a typo you noticed.
   Anything you need to write for yourself goes to scratch outside the target
   repo.
2. **Neither file is written until the user agrees, in that conversation, having
   seen the content.** Not a summary of it — the content; a file written on
   inferred consent is one somebody has to review after the fact.
3. **The substitution test governs every sentence in both files.** A sentence
   that answers a question `ask` could have answered off the code does not go in,
   however well it reads. The test is applied per sentence and not per section.
4. **The inventory reports what a file declares and never infers.** `package.json`
   declaring `"dev": "next dev"` is a fact about that file; "the dev server runs
   on port 3000" is not, unless something declared it. A declaration can be
   pointed at, and an inference cannot be checked by anybody who comes later.
5. **No project-type classifier.** The repository is not resolved to one of
   service / CLI / library / frontend, and no section matrix keys off such an
   answer. Sections are chosen per surface the inventory found. A repository with
   two surfaces gets two usage sections.
6. **Every `gotcha` this skill writes carries at least one `--anchor`, and
   `--repo-root` alongside it.** `add` refuses an unanchored `gotcha`, and one
   whose file or line range does not exist. The requirement does not relax on
   somebody else's checkout; there `--repo-root` supplies the tree the lines are
   read out of.
7. **No diagram is ever written to the memory log**, and the one diagram this
   skill may write goes in the `README.md` alone — never in `CLAUDE.md`, never in
   a record body.
8. **A README the skill did not write is not audited, retrofitted or tidied.**
   Two changes to an existing README are permitted and no others: the content of
   the single section that enumerates that repository's surfaces, by step 6; and,
   when no section enumerates them at all, **one new section added on the user's
   explicit agreement** — a new section in somebody's file needs the same
   agreement a new file does. Everything else in that file is somebody else's
   writing and stays exactly as it is, including the parts you can see are stale
   and the commands in it, which step 8 does not check.
9. **Nothing is asserted about the repository's own history, quality or
   roadmap.** Not "recently refactored", not "well tested", not "planned for the
   next release": none of it is derivable, and none of it survives the next month.
10. **A version, a framework's shape or a tool's flag is resolved, never
    recalled.** The manifest says which version is pinned; read it. When the
    README needs a claim about how a tool behaves, resolve it — `context7` if
    available, otherwise the pinned source in the dependency tree — or leave the
    claim out.
11. **This skill writes two files and stops.** No objective, no criteria, no fix,
    no invocation of `plan`, `work` or `debug`. When bootstrapping turns up work
    worth doing — a command in the CI that no manifest declares, a surface with no
    entrypoint at all — name it in one line and leave the next move to the user.
12. **Conversation in the user's language; everything written to disk in
    English.**

## The memory log

Read `references/procedures/the-memory-log.md` before the first `memory`
command: the log, its twelve commands, what `memory kinds` alone reports, and how
`--dir` reaches another repository's log.

### The one directory that decides everything: the target repository

This skill is usually pointed at a repository other than the one it is running
in, and **the log it reads and writes is the target repository's log**: a
constraint about how some code misleads belongs next to that code, and filed
anywhere else it is a fact nobody will ever query for.

So settle the target once, at step 1, as an absolute path, the way
`references/procedures/resolving-the-target-repository.md` says: the bare
`git -C … rev-parse --show-toplevel`, the stop on empty output, the `--dir` and
`--repo-root` pair on every command that accepts each, and the `bad_scope` stop.
No block in this skill captures one command's output for a later command, by
`references/procedures/shell-discipline.md`. When the derivation prints nothing,
say so and ask for the repository's absolute path; then take the answer, confirm
the path printed, and use it.

`<target-repo>` in the commands below is the placeholder for that path,
substituted literally into every command and every file you read or write —
`<target-repo>/README.md`, not `README.md`, because a relative path here writes
into whatever directory the session is standing in.

Leave the brackets unquoted, by that procedure; quoted and unsubstituted, step
1's `[ -f <target-repo>/README.md ]` answers false without a word. The quotes go
in at substitution time instead, when the absolute path you paste contains a
space: unquoted, that test errors and prints no `readme-exists`, which sends the
run to step 5 to author a new README.

### What this skill writes, and under what

```
--plan repo-bootstrap   --kind gotcha        --anchor <path>:<first>-<last>
--plan repo-bootstrap   --kind open-question
```

`--plan repo-bootstrap` is **fixed**, and it is not whatever objective tree is in
flight in the session that invoked this skill: a constraint about how a
repository's code misleads belongs to no objective and outlives every one of
them.

`work`'s start-up read bounds its `gotcha` query by `--plan <tree-slug>`, so a
constraint written here reaches a later session by its `--about` tags and by the
`CLAUDE.md` pointer, not by the tree filter. Tag accordingly — step 4 says how.

`--kind gotcha` is the kind for a constraint the code obeys without stating it —
exactly what the interview's question 2 produces, which nothing regenerates. It
is the one kind the CLI refuses without an anchor.

`--kind open-question` carries an interview probe that came back unanswered —
see step 3. It is not a placeholder for a `gotcha` you could not anchor; it is the
record that says nobody in the room knew, so the next session does not read the
silence as "there is nothing here".

`query` withholds above the count `memory kinds` reports, which step 1's log
read can run into. A convention some neighbouring repository already settled is
worth finding through `--dir <another-repo>` before the interview asks for it a
second time.

## Steps

### 1 — Settle the target, and find out what is already there

Derive the target path first, by the section above, and keep it where you can
read it: everything downstream depends on it.

Then read four things about it, in this order, because each one changes what the
rest of the run does:

```bash
ls -a <target-repo>
[ -f <target-repo>/README.md ] && echo readme-exists
[ -f <target-repo>/CLAUDE.md ] && echo claude-exists
memory query --dir <target-repo> --count \
  | python3 -c 'import sys,json; print("log-has-records" if json.load(sys.stdin)["count"] else "log-is-empty")'
```

**`README.md` present** routes the README half of this run through step 6 instead
of step 5: you are regenerating one section of somebody's file, not authoring a
new one.

**`CLAUDE.md` present** is a stop for that half until the user says otherwise.
Ask, in one line, whether to leave it, add to it, or replace it — and if the
answer is to add, treat its existing content the way hard rule 8 treats an
existing README: the only lines you touch are the ones you are adding.

**`log-is-empty`** is not an error and needs no `init`. Any `memory` command that
resolves a location creates `.ai-kit/`, this query included, so the directory is
evidence of nothing; the count is the number of records the CLI can read back,
which is the question being asked. `--count` reports it with `records: []`;
`--limit 1` would hand over one record whole and `--body-lines 0` every record
without its body, and neither answers the count alone. It means step 4's first
`add` will be the first record this repository's log has ever held, and **that
gets announced when it happens** — not asked about, announced: the invocation is
the consent, and the user is owed knowing that this repository now has a log
with content in it and what that content is.

**`log-has-records`**: read
[a log that already holds records](references/log-with-records.md) now — the
three reads that bring back its gotchas, its changed anchors and its decisions,
how to narrow them when `truncated`, and what each answer does. On
`log-is-empty`, say in one line what came back, including nothing: a `count: 0`
says the query came back empty, and that is what to say.

Finally, say back what you are about to do — which repository, which of the two
files are being created and which regenerated — and go. This is a readback, not
an approval gate; the approval gate is step 9, where there is something to
approve.

### 2 — Build the declaration inventory, in this order

This is the step everything else rests on. It is a **reading procedure**, not a
scanner: you read files, in the order below, and record what each one literally
declares along with the path it declared it at. No per-language parser has to be
maintained, at the price of an inventory that is not byte-identical between two
runs.

Record every row as three things: **what you read**, **what it declares, in its
own words**, and **`path:line`**. A row with no path is not a row.

**a. The root, first.** `ls -a` output from step 1, plus `.gitignore`, plus the
top-level directory names. This is the surface list: every top-level directory
that holds code or configuration is a candidate surface, and the ones the
inventory ends up naming are what step 5's layout section enumerates and what any
diagram's nodes are drawn from.

**b. Every manifest, and every manifest — not the first one that matches.** A
repository may declare more than one ecosystem and the common case here is that it
does. Read all of them; nothing is skipped because something else was found
first.

- **Go** — `go.mod`: the module path and the `go` directive. `go.work` if
  present: every module in the workspace is a surface. Every directory containing
  a `package main` file is an entrypoint, `cmd/*` conventionally. A
  `.golangci.yml`, `.golangci.yaml` or `Makefile` lint target is what says how it
  is linted; the absence of one declares nothing.
- **Python** — `pyproject.toml`: `[project] name`, `version`,
  `requires-python`, `dependencies`, `[project.scripts]` (each entry is a
  console entrypoint), `[project.optional-dependencies]`, and whatever
  `[tool.*]` tables are present — `[tool.poetry]`, `[tool.uv]`, `[tool.ruff]`,
  `[tool.pytest.ini_options]` each declare a tool that is actually configured.
  Then `setup.py`/`setup.cfg`, `requirements*.txt`, `tox.ini`, `noxfile.py`,
  `Pipfile`, and a `__main__.py` anywhere as an entrypoint convention.
- **TypeScript / JavaScript** — `package.json`: `name`, `private`, every key of
  `scripts` verbatim, `bin`, `main`/`module`/`exports`, `engines`,
  `packageManager`, and `workspaces` — a `workspaces` array means every entry is
  its own surface with its own `package.json` to read. Then the lockfile, which
  is the only honest statement of which package manager is in use
  (`package-lock.json` → npm, `yarn.lock` → yarn, `pnpm-lock.yaml` → pnpm,
  `bun.lockb` → bun), and `tsconfig.json`, plus any framework config that
  declares an entrypoint by convention (`next.config.*`, `vite.config.*`,
  `astro.config.*`).
- **Rust** — `Cargo.toml`: `[package] name`, `edition`, `rust-version`,
  `[[bin]]` entries and `src/main.rs` as the default one, `[lib]`,
  `[features]`, and `[workspace] members` — again, every member is a surface.
  Then `rust-toolchain.toml` for the pinned toolchain.

**c. Task runners, whatever the language.** These are frequently more accurate
than the manifests, because they are what somebody types: `Makefile` targets (the
target name and its recipe), `justfile`, `Taskfile.yml`, `Rakefile`, `mise.toml`,
`docker-compose.yml` services and their `command`s, `Dockerfile` `CMD` and
`ENTRYPOINT`, `Procfile`.

**d. CI, which is the most honest statement of how the project is built and
tested.** `.github/workflows/*.yml`, `.gitlab-ci.yml`, `.circleci/config.yml`,
`Jenkinsfile`. Take the actual commands the steps run. A command that appears in
CI and in no manifest is a real command and belongs in the inventory with the
workflow file as its path — this is the row that most often rescues a quickstart.

**e. Environment and configuration, as declared.** `.env.example`,
`example.env`, `.env.sample`, `.env.template`, `config/*.example.*`, a
`values.yaml`, a settings schema. Every key in them, verbatim.

**f. Anything else that declares itself, and what nothing declares.** When a
manifest of a language not named above turns up — `pom.xml`, `Gemfile`,
`*.csproj` and the like — when there is no example file or it is visibly shorter
than the surface it configures, or when the repository declares none of this,
read [where the declarations fall short](references/inventory-gaps.md) now. An
unrecognised manifest is reported by name and read literally, never skipped, and
no quickstart is assembled out of what repositories like this one usually do.

**On a monorepo**, the inventory will find several manifests and possibly several
READMEs. The procedure reads all of them and the surface list carries every
workspace member. What this skill does *not* do is decide which of several
READMEs is "the" README: say what you found and ask which file this run is about.

Close the step by putting the inventory in front of the user as a short list —
surfaces found, commands declared, configuration keys, and the gaps. It is
cheaper to be corrected here than anywhere later.

### 3 — Ask the four things the code cannot be asked

Everything else in this run comes off the repository. These four do not exist
anywhere in it, and the highest-value one is the second.

**One round trip, not four turns.** One `AskUserQuestion` carrying all four:

1. **What is this repository for, in one line, and who uses it?** The name of a
   module is not a purpose and a directory listing is not an audience. This is the
   first line of the README and nothing in the tree contains it.
2. **Where does the code mislead a reader who only reads it?** Where would a
   careful reader draw a conclusion that is wrong — a name that means something
   else, a value that looks configurable and is not, an order that looks
   incidental and is load-bearing, a retry count fixed by somebody else's rate
   limit. This is the question that extracts what reading the code would get
   *wrong* rather than what it says, and each answer becomes an anchored `gotcha`
   in step 4.
3. **What must an agent working here never do, or always do?** The invariant that
   no file states — a migration that is never edited after it ships, a generated
   file that is never hand-edited, a directory whose contents are somebody else's
   contract. These are the `CLAUDE.md`'s critical rules and there is no other
   source for them.
4. **Which command do you actually run to build, test and run this locally, and
   what does the inventory have wrong?** Ask this holding step 2's list, so the
   question is a correction rather than an interrogation. What comes back here is
   what fills a quickstart the declarations could not.

Do not ask anything the inventory answered: it costs the user a turn to tell you
what the repository already told you, and teaches them that answering carefully
is optional.

**When the person in the room does not know this repository** — they inherited
it, they are bootstrapping somebody else's checkout — take "I don't know" as a
complete answer to questions 2 and 3 and read
[interview answers nobody can give or anchor](references/interview-unknowns.md)
now for the record it leaves and what the `CLAUDE.md` then carries.

### 4 — Write the interview's constraints to that repository's log, anchored

Each answer to question 2 becomes **one `gotcha`, one record**, written now,
before either file is composed. One record per constraint and never one record per
interview: the anchor check reports per record, so a rewrite touching one of
several bundled constraints condemns the others with it.

**These records are written here and they stand whatever the user decides at step
9.** The log is append-only, and what the user just told you about how their code
misleads is true whether or not they want a README today; step 9's gate is over
the two files, and only over them. A user discovers that asymmetry afterwards, so
the announcement at the end of this step states it to them in words.

The anchor is the misleading code itself. Ask which lines the answer is about if
that is not already clear: the person who just described the trap is the only one
who can point at it.

```bash
memory add --dir <target-repo> --repo-root <target-repo> --plan repo-bootstrap --kind gotcha \
  --title "<the constraint, stated so a later session can check it>" \
  --body "<why the code is shaped this way, and what a reader of it would conclude instead>" \
  --about <area>,<path-prefix>/ \
  --anchor <repo-relative path>:<line> \
  --anchor <repo-relative path>:<first>-<last>
```

**The code it constrains goes in `--anchor`, not in the body.** `add` refuses a
`gotcha` carrying no anchor — `"at least one anchor is required: pass --anchor
path:line or --anchor path:first-last"`, exit 1 — and it refuses one whose file or
line range does not exist, so a citation you fumbled fails here.
`--repo-root <target-repo>` is what lets it read those lines out of the target's
working tree. The flag repeats; cite every place the constraint reaches. Lines are
1-based and the range covers both ends.

Draw the range **tight** — the lines the constraint actually binds, not the whole
function: too wide and every unrelated edit reports `changed`, and a record that
cries wolf gets ignored.

`--about` gets both the area and the path prefix, ending the prefix in `/`: these
records are filed under `repo-bootstrap`, so a `--plan`-bounded query in some
other tree will not see them, and the tags are what is left.

**An answer you cannot anchor is not written as a `gotcha`**, and no anchor is
drawn at a plausible-looking file to satisfy the flag: read
[interview answers nobody can give or anchor](references/interview-unknowns.md)
now for its two honest homes.

Then confirm what landed, and **announce the log if this run is what put anything
in it**:

```bash
memory anchors --dir <target-repo> --repo-root <target-repo> --plan repo-bootstrap --kind gotcha --current --id "<id>,<id>"
```

**`--id` carries the ids the `add` calls above printed** — one per gotcha this run
wrote, comma-separated. They are already in front of you and you type them in;
nothing here captures one command's output into another. Without them the filter
is every gotcha ever written under `repo-bootstrap` in that repository, which is
not the set this step is confirming.

`not_found` empty says every id you pasted is in the log; `checked` equal to
`matched` says every one of them is anchored; `counts.still_holds` equal to
`checked` says every anchor resolves against the code right now, which for records
written seconds ago is the only acceptable answer. Anything else means a range was
drawn at the wrong place — say so and write the corrected record, since nothing
already written is ever edited.

Then say what landed, in words, here and not at step 9 — including that it stands
whatever step 9 decides, which an append-only log will not let them undo:

> Escribí `<n>` gotchas en el log de memoria de este repo. Quedan ahí pase lo que
> pase con los dos archivos: el log es append-only y esto no se deshace. Lo que
> vas a aprobar o rechazar al final son el `README.md` y el `CLAUDE.md`, no esto.

And if step 1 printed `log-is-empty`, these are the first records this repository's
log has ever held, so say where they live in the same breath:

> Este repo no tenía nada guardado: estos `<n>` gotchas son los primeros de su log
> de memoria, que es append-only y se lee con el CLI `memory`. En el árbol del repo
> no queda más que `.ai-kit/`, afuera de git por su propio `.gitignore` adentro, sin
> tocar el `.gitignore` del repo. El `CLAUDE.md` va a apuntar ahí.

### 5 — Compose the README, section by section

Only for a repository with no README; one that has one goes to step 6.

The sections below are the specification. **Four are always written** and the
rest are written when the inventory found the thing they are about — a
configuration section for a repository with no configuration is a heading with an
apology under it.

**Name and one-line purpose — always.** The name, and question 1's answer as one
sentence. Nothing else above the first heading.

**Quickstart — always.** The shortest path from a fresh clone to something
running or a test passing: prerequisites with their declared versions (from the
`go` directive, `requires-python`, `engines`, `rust-version`), then the commands.
Every command here traces to an inventory row or to question 4's answer, and step
8 checks that.

**Layout of top-level surfaces — always.** One line per surface from inventory
row (a): the path and what it is. Not a file listing and not a description of
what is inside each one — the path is what lets the reader go look, and the
looking is `ask`'s job.

**Pointers — always.** Where the reader goes next: `CLAUDE.md` for agent-facing
rules, the memory log for this repository's recorded constraints, and whatever
external surface the inventory turned up (a CI dashboard, a published package, a
deployment target). Pointers, not summaries.

**Usage — one section per surface, chosen by what the inventory found.** A
repository with an HTTP service and a CLI gets a usage section for each; a
repository with a service and a web dashboard gets both, and this is the case a
project-type classifier resolves to one and loses. What goes in each is what the
surface declares about being used: the command and its declared flags for a CLI,
the declared port and the entrypoint for a service, the install line and the
public entrypoint for a library, the dev command for a frontend. There is no
matrix and no priority order — the sections are the surfaces.

**Configuration — when the inventory found configuration.** The variables and
what each is for, from the example file's own keys or from the `path:line` where
the code reads them. A variable whose purpose nothing declares is listed with
what it is called and nothing invented about it.

**Development — when the inventory found a way to develop.** Test, lint and build
commands as declared, and the declared toolchain versions.

**Overview diagram — conditional.** It is written **only when the inventory
found more than one piece that hands off to another**; when it did, read
[the overview diagram](references/overview-diagram.md) now for what its nodes
and edges may be.

#### What a README never receives

The substitution test decides every sentence, and these six are where it fails
most often and most expensively:

- **Per-feature prose.** How a feature works is a question the code answers, and
  the answer changes on the next commit while the paragraph does not.
- **Architecture deep-dives.** Layer-by-layer explanations of the internals. The
  overview diagram is the whole allowance for structure, and it stops at who hands
  off to whom.
- **Sequence diagrams and any per-request call-path rendering.** The densest
  restatement of the code there is, and the fastest to go wrong.
- **An API reference dump.** Endpoints, parameters, response shapes. Generated
  from the code or read from the code, never transcribed into prose.
- **A copy of the changelog or release notes.** They have a file; point at it.
- **A roadmap.** What is intended is not what exists, and a README that mixes
  them makes the reader unable to tell which sentences describe the repository in
  front of them.

Each of these fails the substitution test: it answers a question `ask` could
answer off the code at the moment of asking, or a question that belongs to a
surface that already exists.

### 6 — When a README already exists: regenerate the one section that enumerates surfaces

When step 1 printed `readme-exists`, read
[a README that already exists](references/existing-readme.md) now: it finds the
one section that enumerates surfaces by matching the inventory, never by heading
name, regenerates that section's content and nothing else, and shows it as a
diff in step 9.

### 7 — Compose the CLAUDE.md, as a router and nothing more

The `CLAUDE.md` is read at the start of every session in that repository, by
something that can read the entire repository itself. So it carries **only what
the code cannot be asked for**, and there are exactly three things:

1. **The build, test and run commands that are not derivable from the tree.** The
   incantation with the flag that has to be there, the environment variable that
   has to be set first, the service that has to be up. A command that is one
   `package.json` read away does not go here.
2. **The invariants no other surface states** — question 3's answers. Stated as
   rules, in the imperative, one line each. "Never hand-edit `client/generated/`;
   regenerate it with `make client`." An invariant with a reason is worth two
   without one.
3. **A pointer to where that repository's gotchas live in its memory log** — the
   command, not the content:

   ```bash
   memory query --kind gotcha --current
   memory anchors --kind gotcha --current
   ```

   The pointer and not a copy: the log's copy is anchored and `memory anchors`
   says whether it still describes the code, while a copy in this file is a claim
   about code that nothing can check.

   **This pointer is written even when there are no gotchas yet**, which on a
   fresh repository is the ordinary case: it gives them a home for when they
   appear.

**What the `CLAUDE.md` does not contain**, stated as flatly as the README's list:
**no architecture summary and no flow description.** No module map, no "the
request goes through X then Y", no directory inventory, no layer diagram, no
mermaid at all, no restatement of the README. Every one of those is a question
`ask` answers off the code with a `path:line`, and wrong within a month.

Keep it short enough to be a router — a page, not a document: the three things
above do not fill more, so what runs past it failed the substitution test. When
it runs long, the fix is deleting what the code could have been asked, never
trimming the pointer.

### 8 — Run the commands check

Every command the produced README cites is compared against the declaration
inventory, before anything is written, as a step of this invocation.

On the step 6 path, read
[a README that already exists](references/existing-readme.md) now: there the
check covers the regenerated section and nothing else.

Take each command string in the composed README — quickstart, usage, development,
every fenced block — and find the inventory row it came from. Report the result as
three lists:

- **Declared** — the command appears in an inventory row, with that row's
  `path:line`. This is the ordinary case and it is what makes the README's
  commands checkable at all.
- **From the user** — the command came from question 4, and the row is the
  conversation. Named separately because it is trustworthy for a different reason
  and nothing in the repository backs it.
- **Unverifiable** — the command appears in **neither**. Report it with exactly
  that word:

  > `<command>` no aparece en ninguna declaración del repo — **no verificable**.
  > Puede ser correcto y no hay nada acá que lo respalde.

**Unverifiable is not wrong, and the wording matters.** The declared set is
incomplete by construction — an uncommitted `.env`, a command in somebody's shell
history — and reporting such a command as an error would train the user to
ignore the check. Separate the commands with a path behind them from the commands
without one, and let the person who knows decide.

An unverifiable command has two honest endings: the user confirms it, and it
becomes a "from the user" row; or nobody can confirm it, and it comes out of the
README, because a quickstart command is the first thing a newcomer runs.

**This check runs here and never automatically.** No hook invokes it, no step of
`plan`, `work` or `debug` calls it, and it does not become a background audit of
READMEs this skill did not write. An automatic audit of documented claims was
rejected on purpose: it produces findings nobody acts on, every run, forever.

### 9 — Put it in front of the user, write on agreement, and stop

Show the whole thing, in the chat, before anything reaches the disk:

- The **`README.md`** in full — the composed file for a new one, or the
  before-and-after of the single regenerated section for an existing one.
- The **`CLAUDE.md`** in full.
- The **commands check**, with its three lists.
- **The gaps**: what the inventory could not establish, the questions that came
  back unanswered, the surfaces with no declared entrypoint — the part the user
  would otherwise discover by acting on a hole.

Then ask, once, whether to write. **Silence is not agreement and neither is
enthusiasm about the content.** An edit they hand back is the decision; take it
literally and do not re-litigate it.

On agreement, write exactly the files that were shown, at absolute paths under
`<target-repo>`, and nothing else — no directory, no `docs/`, no scratch file left
behind. Then say what landed: the two paths, and the log path if step 4 wrote the
first records into it.

**On a refusal, neither file is written and the run ends there** — no partial
write, no "I'll leave the CLAUDE.md at least", no file in scratch for later. Say
what that leaves behind: step 4's `gotcha` records are on disk and stay there, by
the rule stated in that step, and the composed files exist only in this
conversation, already above in the chat.

Then stop. If the run turned up work worth doing — a command in CI that no
manifest declares, a surface with no entrypoint, a `gotcha` whose anchor came back
`changed` in step 1 and that nobody settled — name it in one line and leave the
next move to the user. Turning it into an objective is `plan`'s job, invoked by
them.

## Key principles

- **A sentence is written only if it answers a question no other surface can be asked.**
- **Declarations are read; nothing is inferred** — what a file says can be pointed at.
- **Sections follow the surfaces, never a type** — a repository may be three things at once.
- **The traps go in the log, anchored; the files point at them** — a copy in `CLAUDE.md` is uncheckable once the code moves.
- **A command with no path behind it says so** — unverifiable, not wrong.
- **One picture, one level, one place** — who hands off to whom, in the README, only when there is more than one piece.
- **The target repository is read, not touched** — two files it asked for and its own log.
- **It bootstraps and stops** — what happens next is the user's to decide.
