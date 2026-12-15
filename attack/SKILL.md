---
name: attack
description: Implement the agreed change with fresh subagents, independently review and simplify it, run unit tests, and report commit readiness. Invoke explicitly after agreeing on a solution.
---

Use the agreed scope and constraints from this conversation. If the target is genuinely ambiguous, clarify it before editing.

## Review
- Check if the ask is genuinely necessary and if it's a fix request from code review, that it was introduced by this branch. If the issue is present in develop and fixing that is not the whole point of this branch, say so and abort implementing further.

## Coordinate

Leave Playwright and manual browser testing to `$verify`. Apply this scope to every subagent. Do not write, run or delegate browser tests during `$attack`.

- Stay responsible for scope, integration and verification. Launch fresh subagents without inherited conversation history for each phase. Give each only the original issue, acceptance criteria, relevant files or references, constraints and a bounded assignment.
- Assign disjoint ownership for parallel edits. Use one worker for indivisible work. Preserve unrelated changes and respect repository and user restrictions.
- Monitor workers. Interrupt scope drift and retry loops. Require new evidence or a changed approach before retrying. If blocked, report the specific obstacle and continue independent work.

## Implement and review

1. Delegate the smallest complete fix. Reuse existing patterns and avoid unrelated cleanup, speculative abstractions and unnecessary dependencies. Include focused unit regression tests where warranted.
2. Once integrated, launch fresh independent reviewers. Give them the original requirements and actual changes without the implementers' conclusions. Have one check whether the original issue is resolved and identify regressions or side effects. Have another look for unnecessary code, complexity and opportunities to shrink the change without losing correctness or coverage.
3. Check findings against the code. Delegate justified corrections within scope, then recheck affected behavior. Avoid cosmetic churn and open-ended review cycles.

## Validate and report

- Run the relevant unit tests on the final changes. Report actual results and distinguish known pre-existing failures from unverified causes.
- If browser verification is relevant, list the workflows and expected outcomes still to check with `$verify`. Account for that gap when assessing commit readiness.
- Summarize changes, review findings and resolutions, test results, remaining risks and commit readiness. If ready, suggest a short commit message per affected repository.
- Include a list of the files changed and how many lines of code were added/deleted on each.
- Do not commit, push or deploy.
