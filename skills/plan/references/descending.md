# Descending into a child

Read by `plan` at step 8 when what step 7 just recorded is not executable.

**If it is not executable**, do not stop at the top of the tree. Offer to plan
one of its children right now, in this same conversation:

> `<title>` no entra en una sesión. Abajo veo `<A>`, `<B>` y `<C>` como
> candidatos. Puedo planear uno ahora mismo — ¿con cuál arrancamos?

The user picks; never pick silently among several. Then go back to step 1 for
that child, with the objective you just recorded as its parent, and do the whole
thing again: place it, look, propose it and wait for the reply, ask what is
genuinely ambiguous about *it*, put your judgment calls on the table, write its
draft, show it in chat for approval, record it with
`derives_from`. Stop descending at the first objective that passes all five parts
of step 5's test — that one is what goes to `work`.

The child's `explore` does not start from nothing. Hand it what the parent's
`## Findings` already established — the `findings` array as it came back, each
element keeping its `claim` and its `evidence` — and ask it to revalidate those
and explore what is new, instead of establishing the topic again:

```
topic: <the one question that decides the shape of this child>
repo_root: <absolute path>
scope: both
prior_findings: <the parent's findings, claim and evidence intact>
```

It returns `revalidated` alongside its own `findings`: one
`{claim, evidence, verdict}` per inherited claim, with `verdict` exactly one of
`still_holds`, `changed` or `could_not_check`. That is what tells you which case
you are in — you cannot know before checking the anchors whether this child needs
a full exploration or a paragraph of updates. A claim that still holds is a file
nobody has to read twice; `changed` and `could_not_check` are where the child's
own looking starts.

**Stop descending when the context is filling**, before opening the next child
rather than partway into it: every level costs another `explore` and another
round with the user in this same context — the round is larger now that it
carries step 4's checkpoint, and the `explore` is smaller when the parent's
findings still hold — and step 5's second sizing bullet already says what a
context that fills up does to the objective it is holding. The objective step 7
just recorded is the parent the next session picks up from, so say which child
comes next and hand over a prompt the user can paste into a fresh session:

```
Seguí el árbol `<tree-slug>` en <repo>. Corré el skill `plan`: el padre es
`<parent title>` (`<parent id>`), ya registrado; el próximo hijo a abrir es
<one line>.
```

A descent that runs out of room mid-level is worse than one that stopped cleanly
a level early, because the objective it was about to write is the one nobody will
remember.

Only the child being opened now becomes a record. The rest stay as prose in the
parent's `## Orientation`, a sentence each, until somebody is about to work one.
Turning them all into records up front is the phase list this shape exists to
avoid, written at the moment you know least about them.

None of this commits to a depth. Two levels is common, one is fine, and an
objective that passes the five-part test on the first pass never has a child at
all.
