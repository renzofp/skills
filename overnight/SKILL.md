---
name: overnight
description: Run $attack and $validate unattended after agreeing on a solution. Invoke explicitly to implement, verify, fix confirmed findings and recheck the result.
---

## Workflow

Read [`$attack`](../attack/SKILL.md) and [`$validate`](../validate/SKILL.md). Respect each skill's constraints within its phase.

Follow the [worktree policy](../instructions/worktrees.md) before starting or resuming. Unattended operation grants no permission to create or remove worktrees. Defer any work that requires unapproved isolation.

Start or resume the [living handoff](../instructions/working-agreements.md#living-handoffs) before implementation. The coordinator updates it between phases using each phase's report, then continues automatically. Record whether the correction round has been used so resuming cannot reset the limit.

Use the named `agent_type` assignments and fallbacks in each skill. The coordinator runs both phases. Do not spawn an extra team around them.

1. Run `$attack` with `frontend` or `backend` for implementation and unit tests. Use independent `behavior_validator` and `change_auditor` reviews, plus `security_reviewer` for sensitive changes.
2. Run `$validate` with a new `behavior_validator` against the original acceptance criteria. Use `debugger` for unexpected failures. Keep application fixes out of verification and browser work out of implementation. The main agent performs the manual browser checks.
3. If verification confirms unmet requirements or regressions introduced by the change, invoke `$attack` again with those findings, evidence and reproduction steps. Preserve verification tests. Exclude unrelated defects, speculative fixes and environment failures.
4. After corrections, invoke `$validate` again on the affected workflows and relevant regressions. Limit the run to one correction round. Report any remaining failures.

## Unattended operation

Apply these instructions to every phase and include them in each subagent assignment.

- Assume the user is away. Continue through implementation, review, corrections, validation and reporting without asking whether to proceed. Send progress updates without waiting for replies. Subagents return blockers to the coordinator.
- Resolve questions from the conversation, agreed requirements and repository evidence. For routine choices, take the smallest reversible approach consistent with existing patterns.
- If the target remains genuinely ambiguous or a decision would change scope or agreed behavior, defer the affected work before editing it. Record the decision needed for the final report.
- Stay within existing permissions. Prefer authorized alternatives when an action would require user input. Respect mandatory approvals and denials. Never treat silence as consent.
- Continue all independent work, including review and tests of completed changes. Finish when the workflow is complete or no authorized work remains.

Combine both skills' reporting requirements in one final report. Distinguish initial findings from final results, identify fixes and unresolved items, and assess commit readiness against the final code. Include material assumptions, deferred work, verification gaps and the exact input needed to resume.
