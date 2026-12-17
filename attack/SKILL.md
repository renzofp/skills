---
name: attack
description: Implement the agreed change, use frontend or backend specialists and independent correctness and scope reviews, run unit tests, and report commit readiness. Invoke explicitly after agreeing on a solution.
---

Use the agreed scope and constraints from this conversation. If the target is genuinely ambiguous, clarify it before editing.

## Review
- Check if the ask is genuinely necessary and if it's a fix request from code review, that it was introduced by this branch. If the issue is present in develop and fixing that is not the whole point of this branch, say so and abort implementing further.

## Coordinate

Do not write, run or delegate browser tests during `$attack`. Report any browser checks needed separately. `$validate` is an optional follow-up.

- Stay responsible for scope, integration and verification. For each assignment below, pass the named role as `agent_type` with `fork_turns="none"`. Start a new instance for each phase. Give each only the original issue, acceptance criteria, relevant files or references, constraints and a bounded assignment.
- Assign disjoint ownership for parallel edits. For an indivisible change, choose the specialist responsible for the main behavior. Preserve unrelated changes and respect repository and user restrictions.
- Only if a named role is unavailable, use a fresh generic agent with the same assignment and constraints and report the substitution. Keep reviews independent and read-only. If delegation is unavailable, implement directly, perform separate self-review passes and report the lack of independent review.
- Monitor workers. Interrupt scope drift and retry loops. Require new evidence or a changed approach before retrying. If blocked, report the specific obstacle and continue independent work.

## Implement and review

1. Delegate the smallest complete fix to `frontend` for UI work or `backend` for logic, APIs and persistence. Reuse existing patterns and avoid unrelated cleanup, speculative abstractions and unnecessary dependencies. Include focused unit regression tests where warranted.
2. After integration, independently assign `behavior_validator` to check the fix and regressions, and `change_auditor` to identify unnecessary scope or complexity. Add `security_reviewer` for security-sensitive changes. Give each the original requirements and actual changes without the implementers' conclusions.
3. Check findings against the code. Assign justified corrections to a fresh `frontend` or `backend` agent within scope, then recheck affected behavior. Avoid cosmetic churn and open-ended review cycles.

## Validate and report

- Run the relevant unit tests on the final changes. Report actual results and distinguish known pre-existing failures from unverified causes.
- If browser verification is relevant, list the workflows and expected outcomes still to check. Account for that gap when assessing commit readiness.
- Summarize changes, review findings and resolutions, test results, remaining risks and commit readiness. If ready, suggest a short commit message per affected repository.
- Include a list of the files changed and how many lines of code were added/deleted on each.
- Do not commit, push or deploy.
