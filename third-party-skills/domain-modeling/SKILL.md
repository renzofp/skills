---
name: domain-modeling
description: Build and sharpen a project's domain model. Use when discussing codebase terminology, writing or editing a GLOSSARY.md, or recording or editing an ADR.
---

# Domain Modeling

Sharpen the domain model through terminology challenges and edge cases. Record terms and
decisions as they settle. Reading a glossary alone does not invoke this skill.

Read the active project's AGENTS.md and shared agreements. Resolve skill references here
and source/documentation paths in that project. Use its existing authoritative
documentation.

## File structure

Most repos have a single context:

```
/
├── GLOSSARY.md
├── docs/
│   └── adr/
│       ├── 0001-event-sourced-orders.md
│       └── 0002-postgres-for-write-model.md
└── src/
```

If a `GLOSSARY-MAP.md` exists at the root, the repo has multiple contexts. The map
points to where each one lives:

```
/
├── GLOSSARY-MAP.md
├── docs/
│   └── adr/                          ← system-wide decisions
├── src/
│   ├── ordering/
│   │   ├── GLOSSARY.md
│   │   └── docs/adr/                 ← context-specific decisions
│   └── billing/
│       ├── GLOSSARY.md
│       └── docs/adr/
```

Create files lazily, using the active project's established documentation destinations.
Where the project has no existing destination or conflicting rule, create `GLOSSARY.md`
when the first term is resolved and `docs/adr/` when the first ADR is needed. An
existing decision register remains authoritative; link rather than duplicate its
decisions.

## During the session

### Challenge against the glossary

When the user uses a term that conflicts with the existing language in `GLOSSARY.md`,
call it out immediately. "Your glossary defines 'cancellation' as X, but you seem to
mean Y. Which is it?"

### Sharpen fuzzy language

When the user uses vague or overloaded terms, propose a precise canonical term. "You're
saying 'account': do you mean the Customer or the User? Those are different things."

### Discuss concrete scenarios

When domain relationships are being discussed, stress-test them with specific scenarios.
Invent scenarios that probe edge cases and force the user to be precise about the
boundaries between concepts.

### Cross-reference with code

Check straightforward claims directly. For complex questions, use `architect` as
`agent_type` to trace boundaries between domains or `behavior_validator` to check
a disputed business rule against actual callers. Keep these assignments read-only.
If unavailable, check directly. The main agent owns terminology and document edits.

When the user states how something works, check whether the code agrees. If you find a
contradiction, surface it: "Your code cancels entire Orders, but you just said partial
cancellation is possible. Which is right?"

### Update GLOSSARY.md inline

When a term is resolved, update `GLOSSARY.md` right there. Don't batch these up: capture
them as they happen. Use the format in [GLOSSARY-FORMAT.md](./GLOSSARY-FORMAT.md).

Keep implementation details, specs, scratch notes, and implementation decisions out of
`GLOSSARY.md`.

### Offer ADRs sparingly

Apply the three-part decision test in [ADR-FORMAT.md](./ADR-FORMAT.md).
