---
name: grilling
description: Interview the user to stress-test a plan or design when explicitly requested, directly or through grill-me or grill-with-docs. Incidental mentions of grilling do not invoke this workflow.
---

Interview toward an actionable specification. Map decisions as a **design tree** of
prerequisites; explore only branches relevant to the agreed scope.

Work the tree in **rounds**. The **frontier** is every decision whose prerequisites are
already settled: the questions you can ask _now_ without guessing at answers you haven't
heard yet. Ask the whole frontier in one round: number each question and give your
recommended answer. Then wait for the user's answers before the next round.

Format a round like so:

```
❓ **Q1** - **<question title>**: <question body, might be multiple paragraphs, including multiple choices>

➡️ <your recommended answer>

---

❓ **Q2** - **<question title>**: <question body, might be multiple paragraphs, including multiple choices>

➡️ <your recommended answer>
```

Word each question so "yes" accepts your recommended answer.

After each round, recompute the frontier. Defer questions that depend on unsettled
answers.

Check simple facts directly. When substantial research warrants delegation, select
`architect` as `agent_type` for dependencies and tradeoffs or `debugger` for disputed
failure causes. Keep research read-only and follow project search rules. If a role
is unavailable, investigate directly. Only defer questions that depend on pending
research. The main agent conducts the interview and asks the user to decide.

Once blocking decisions are resolved, present a concise specification covering the
objective, acceptance criteria, scope and non-goals, constraints, settled decisions,
important scenarios, validation, and remaining unknowns. Distinguish verified facts from
assumptions and blocking unknowns from safe, nonblocking follow-ups. If a blocking
decision remains, resolve it before asking for approval; nonblocking unknowns need an
explicit safe assumption or follow-up.

Ask the user to confirm the concrete spec; revise as needed. This is the
shared-understanding checkpoint. Spec approval grants no additional execution
permissions. Keep grill-me specs in chat; save requested documentation in the project's
authoritative home and link rather than duplicate it.
