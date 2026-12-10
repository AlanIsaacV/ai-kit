# The overview diagram

Read by `bootstrap` at step 5 when the inventory found more than one surface that
hands off to another.

**Overview diagram — conditional, and this is the one place a picture earns its
keep.** It is written **only when the inventory found more than one piece that
hands off to another**. A single-module library gets no diagram, and neither does
a repository whose surfaces do not talk to each other. When it is written, it is
mermaid, boxes and arrows, at the level of what exists and who hands off to
whom:

- **Every node is a surface the inventory found.** No node for something you
  reasoned must exist.
- **Every edge is a hand-off you read** — an import across surfaces, a declared
  service dependency in `docker-compose.yml`, a client the manifest depends on.
  An edge you cannot point at is left out rather than drawn faintly; a diagram
  with a guessed edge in it is read with the same confidence as one without.
- **No internal call paths, no per-request sequence, no layers within a
  surface.** That is the densest possible restatement of what the code already
  carries, and it is what step 5's exclusion list refuses below.
