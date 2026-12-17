# ADR Format

Use the active project's authoritative decision register if it has one. Otherwise,
create `docs/adr/` in the project when the first ADR is needed.

## Numbering

Increment the highest existing number by one (`0001-slug.md`, `0002-slug.md`, etc.).

## Template

```md
# {Short title of the decision}

{1-3 sentences: what's the context, what did we decide, and why.}
```

## Optional sections

A single paragraph usually suffices. Include these sections only when useful.

- **Status** frontmatter (`proposed | accepted | deprecated | superseded by ADR-NNNN`):
  useful when decisions are revisited
- **Considered Options**: only when the rejected alternatives are worth remembering
- **Consequences**: only when non-obvious downstream effects need to be called out

## When to offer an ADR

Offer an ADR only when the decision meets all three conditions.

1. **Hard to reverse** — changing course later would be costly.
2. **Surprising without context** — a future reader would ask "why on earth did
   they do it this way?"
3. **A real trade-off** — specific reasons favored one viable option over others.

### Examples

Architecture, context boundaries, integration patterns, technology lock-in, hidden
constraints, deliberate deviations, and non-obvious rejected alternatives may qualify.
For example, record why Ordering and Billing use events instead of synchronous HTTP.
