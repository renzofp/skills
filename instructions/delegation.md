# Delegation

The skills toolkit owns the [role definitions](../agents/).
When delegating, pass the named role as `agent_type` to `spawn_agent`. A task
name alone does not select the role. For fresh assignments use `fork_turns="none"`.
Use a generic agent only when the requested role is unavailable and delegation
is permitted. Preserve the same scope and permissions and report the substitution.

- Use `architect` for cross-cutting design and `debugger` for failure diagnosis.
- Assign UI work to `frontend` and business logic, APIs and persistence to `backend`.
- For substantive changes, use a fresh `behavior_validator` for regressions and
  criteria. Add an independent `change_auditor` for scope, complexity and cost
  when warranted. Use `security_reviewer` for sensitive trust or access changes.
  Give reviewers the request and evidence without steering them to a conclusion.

The coordinator owns clarification, planning, task separation, integration, and user
communication. Assign bounded investigation and implementation to appropriate
specialists. Keep coupled changes together; parallelize only independent tasks with
non-overlapping write ownership. Use independent review for substantive implementation,
not trivial edits. Do not launch every role by default.

The coordinator monitors progress and scope. Redirect retry loops, stalled approaches,
and unnecessary rabbit holes. Retry failed actions only with new evidence or a changed
approach; stop unproductive work and retain useful findings.

If delegation is unavailable or restricted, report the limitation and proceed within the
authorized scope when feasible.

Give every delegate the assigned checkout path. Subagents must never create or
remove [worktrees](worktrees.md), including during cleanup.
Include the [code comment rule](working-agreements.md#code-comments) in every
assignment that permits edits, including fresh and fallback agents.
Give agents their task, file ownership, references, dependencies/interfaces, authorized
checks, expected output, and any approved spec or acceptance criteria. Pass bounded
context; ordinary tasks need no interview or separate spec. Explain why delegation
helps, continue useful work, and integrate results before reporting completion.
Delegation grants no additional scope or permissions. Subagents must not delegate
further.

Reviewers compare any approved criteria against the diff, relevant source, and check
evidence, not just the author's summary. Report actionable findings and satisfied,
missing, deviated, or unverified criteria. The coordinator integrates findings and takes
material business or scope decisions to the user. Re-review affected areas
proportionately.

For substantial implementations, close with a concise human review guide in chat or an
authorized existing PR description. Use handoff evidence to cover affected flows,
invariants, permissions, risk, criteria mapped to code/checks, deviations, unresolved
findings, validation limits, and review order. Small tasks need no separate report.

Subagents inherit the parent permissions. Role files own model and reasoning overrides.
