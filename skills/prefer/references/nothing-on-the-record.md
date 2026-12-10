# Nothing on the record

Read by `prefer` when step 1 found no preference in either scope: the first part
at step 2, the second at step 3, the third at step 4.

## With nothing on the record — one pass, in detail — step 2

```
topic: What are the significant technical choices this repository has made — libraries, tools, layout and patterns — where a real alternative existed? For each one, name what was chosen and where it shows.
repo_root: <absolute path>
scope: both
budget_hint: 12
```

One pass and not two, because there is nothing to validate. Larger than the sweep
above, because this is the run that has to find the areas from scratch — but still
bounded: what it returns is a candidate list to ask about, not a document.

## On the empty branch only the second half applies — step 3

**On the empty branch only the second half of this step applies.** There are no
live preferences, so there is nothing to sort into the three piles below and no
disagreement to reduce to; the single detailed pass stands where the sweep stands,
and everything it returned goes through the candidate test and the two drop rules.
Skip straight there. Running the first half against an empty set is not harmless
bookkeeping — it is what turns a proposal
into a finding, by sorting what the repository does as though something had been
checked against it, and this branch is where that mistake is easiest to make and
hardest to see afterwards.

## On the empty branch, a proposal and not a divergence — step 4

**On the empty branch, nothing above applies except the facet**, which is asked
the same way and for the same reason: whatever the user confirms here becomes a
preference, every preference carries the facet by rule 9, and a first repository
is where a `service/*` vocabulary gets its first word. There are no adoptions on
this branch — an adoption needs a preference to adopt — so the batched line has
nothing to batch and is not said.

The rest of it is where the branch matters most. There is nothing to diverge from,
so **no divergence is presented** — and
saying "the repository diverges from nothing" would be the same claim in a
politer voice. What is presented is a **proposal**, and it is named as one:

> Todavía no hay preferencias guardadas, así que esto no es una comparación: son
> propuestas. Encontré tres elecciones que el repo hizo donde había alternativa
> real. Decime cuáles son tuyas y por qué, y cuáles son simplemente lo que había:
>
> 1. Consultas generadas en vez de ORM — `internal/store/` — ¿decisión o herencia?
> 2. …

The distinction is the whole reason this branch exists separately. A proposal the
user waves through is a preference; a proposal *presented as a finding* is the
repository's status quo laundered into a decision, and once it is on the record
nobody can tell the difference.
