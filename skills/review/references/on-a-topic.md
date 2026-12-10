# The topic map, and a review on a topic

Read by `review` at step 2 when the map program printed a table: the first part
when no topic was named, the second when one was. On a topic, each later part is
read at the step its heading names.

## A table and no topic named — step 2

- **A table and no topic named**: say the readback above, then the map, then ask
  which topic to review, and stop, after step 10's cleanup has removed
  `<work-dir>`. Nothing has been exported and no agent has been launched. First
  this line:

  > Temas por scope de commit, o por directorio cuando ningún commit trae scope;
  > `sin-tema` junta los archivos que sólo trajo un merge. Cada uno se revisa
  > sobre el diff final `<base corta>..<head corta>` reducido a sus archivos; un
  > archivo compartido entra en cada tema que lo tocó.

  then the table, every line the program printed, as it printed it, and then the
  question:

  > ¿Qué tema reviso? Pedímelo como `review <ref, rango o PR> tema <nombre>`, o
  > como `tema <nombre>,<nombre>` para revisar varios juntos en un solo reporte.

  An answer that names one or several of them is that request: start again from
  step 2 with `tema <names>` added to the input, so the map is computed again.

## A topic named — step 2

- **A topic named** runs the program with `show="pick"`, and what it prints
  decides the path.

  Several names separated by commas are one topic: the union of their files and
  of their commits, reviewed in one report. A file that only topics named
  together touched is not shared on that report, since every topic that touched
  it is under review. `sin-tema` can be named alone or with others.

  **A line starting `no such topic; valid names:` stops the run** after step
  10's cleanup, and no agent is launched. It is what the program prints when a name is not on the map or its
  row has no files, and what follows the colon is every name with files, as the
  `Tema` column shows them. Paste that list, as printed, into the message:

  > No hay archivos del tema `<names>` en `<ref, rango o PR>`. Los temas que
  > puedo revisar son: <la lista que imprimió el programa, tal cual>. No lancé
  > ningún agente.

  **Otherwise it prints five lines**: `topics:` with the names as the readback and
  the report write them, `files:` with the files of the union, `shared:` with how
  many of them a topic outside the named ones also touched, `commits:` with the
  short hashes of the union's commits, which step 4 pastes, and last the topic's
  readback, the line starting `Reviso`. It is this one, with `tema` for one name
  and `temas` for several, `<topics>`, `<files>` and `<shared>` the values of the
  lines above it, and the rest what `label`, `base`, `from` and `head` carried:

  > Reviso `<ref, rango o PR>`, tema <topics>: base `<base corta>`
  > (`<de dónde salió>`), head `<head corta>`, `<files>` archivos del tema,
  > `<shared>` compartidos con otros temas.

  **That line is said to the person now, verbatim, as the program printed it, as
  a message of its own, and step 3 does not start until it has been said.**
  Nothing is exported and no agent is launched before it. It is never retyped
  from the template above or rebuilt from the other four lines; the template is
  what the program prints, not something to fill in.

## On a topic — step 3

**On a topic**, nothing here runs until the topic's readback, the line starting
`Reviso` that step 2's program printed, has been said to the person as printed.
Then, a PR's included, the code is the whole head, exported the same
way from the local commit, so that the readers can follow what the topic's files
call and what calls them. What is cut down is the diff and the list of changed
files. The map program writes the topic's files to `changed.txt`, the union's
when several topics were named, and to `topics.txt` every file of the final diff
that a topic outside the named ones touched, followed by a tab and those topics,
which step 8 and step 11 read; it reads the three files step 2 wrote, which are
still there. The diff is the final one with every file outside
the topic taken out:

The two counts at the end are the same number, the `files:` value step 2's
program printed for the topic. A file whose path git has to quote, because it holds a tab, a quote, a
backslash or a newline, falls out of the diff and makes the first count smaller;
it stays in `changed.txt`, so it is still listed as unread if nobody opens it.

## On a topic — step 4

**On a topic**, a PR's included, it is the messages of the topic's own commits
and of no other: the short hashes on the `commits:` line step 2's program printed,
pasted one per argument. For several topics that line holds the commits of all of
them, and for `sin-tema` it holds the change's merge commits, whose messages are
then the whole of what that topic declares:

```bash
git -C <target-repo> log --no-walk --format='%h %s%n%b' "<hash>" "<hash>"
```

## On a topic — step 5

On a topic, that text gets these lines after its first sentence, so that the files
the diff leaves out are not read as missing from the change. `<topics>` is the
`topics:` value step 2's program printed, after `topic` for one name and `topics`
for several:

```
This is the topic <topics> of a larger change: the diff and changed files hold only
the files its own commits touched, and the head under repo_root is the whole
change.
```

## On a topic, rules — step 8

- **On a topic**, a file the topic did not touch may still be one another topic
  changed. For each rule whose `grep` printed `0`, look its path up in the map:

  ```bash
  awk -F '\t' '$1 == "<path>" { print $2 }' "<work-dir>/topics.txt"
  ```

  What it prints is the topics that changed that file, `sin-tema` when only a
  merge did, and the rule is labelled with them rather than inherited. Every file
  of the final diff outside the topics named is there, so nothing printed means
  the change did not touch it, and the rule is inherited.

## On a topic, unread — step 8

**On a topic**, read it with the other topics that share each file instead, which
prints every unread path, followed by a tab and those topics when it is shared.
`topics.txt` already leaves out the topics named, so a file only they touched
prints bare:

```bash
awk -F '\t' 'FILENAME == ARGV[1] { others[$1] = $2; next } { print $0 (($0 in others) ? "\t" others[$0] : "") }' "<work-dir>/topics.txt" "<work-dir>/unread.txt"
```

## On a topic — step 9

**On a topic** the same block runs, and `change.diff` is the topic's, so
`secrets` and `workflows` read only the topic's files. `dependencies` does not
read the diff: it compares every manifest at the base with the one at the head,
so on a topic it is about the whole change, and step 11 says so.

## On a topic — step 11

- **On a topic the report is about that topic alone**, or about the union when
  several were named, and these lines change:
  - the first line names it after what was reviewed and counts its files:
    `Revisión de `<ref, rango o PR>`, `<base corta>..<head corta>`, tema <topics>.
    Leí <leídos> de <total> archivos del tema.`, with `<topics>` the `topics:`
    value step 2's program printed and `temas` for several, where a range written
    `A..B` is named once, as the first line's rule says: `Revisión de
    `e9c19a5..5ea9972`, tema `aum`. Leí ...`, or `Revisión de
    `e9c19a5..5ea9972`, temas `flight`, `restyclient`. Leí ...`
  - `Juzgado contra` ends `(declarada en los commits del tema <topics>)`, or
    `de los temas <topics>` for several.
  - a rule whose anchor is in a file another topic changed, as step 8 found it,
    reads `(del tema <tema>, <tema>)` where `(heredada)` would go. `(heredada)` is
    left for a file no topic changed.
  - in `Sin leer`, a path the awk printed with other topics after it reads
    `<path> (compartido con <tema>, <tema>)`; every other path is bare.
  - the CI line and the `Dependencias` line each end `(de todo el cambio)`, since
    neither is cut down to a topic.
