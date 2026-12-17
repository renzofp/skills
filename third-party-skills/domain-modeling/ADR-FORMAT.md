# ADR Format

Resolve output paths against the active project, not this shared skill directory. If the
project already has an authoritative decision register, use it instead of creating
duplicate ADRs.

ADRs live in `docs/adr/` and use sequential numbering: `0001-slug.md`, `0002-slug.md`,
etc.

Create the `docs/adr/` directory lazily: only when the first ADR is needed.

## Template

```md
# {Short title of the decision}

{1-3 sentences: what's the context, what did we decide, and why.}
```

A single paragraph is enough: record the decision and its rationale.

## Optional sections

Only include these when they add genuine value. Most ADRs won't need them.

- **Status** frontmatter (`proposed | accepted | deprecated | superseded by ADR-NNNN`):
  useful when decisions are revisited
- **Considered Options**: only when the rejected alternatives are worth remembering
- **Consequences**: only when non-obvious downstream effects need to be called out

## Numbering

Scan `docs/adr/` for the highest existing number and increment by one.

## When to offer an ADR

All three of these must be true:

1. **Hard to reverse**: the cost of changing your mind later is meaningful
2. **Surprising without context**: a future reader will look at the code and wonder "why
   on earth did they do it this way?"
3. **The result of a real trade-off**: there were genuine alternatives and you picked
   one for specific reasons

Skip an ADR if any condition is missing.

### Examples

Architecture, context boundaries, integration patterns, technology lock-in, hidden
constraints, deliberate deviations, and non-obvious rejected alternatives may qualify.
For example, record why Ordering and Billing use events instead of synchronous HTTP.
