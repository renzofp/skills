---
name: validate
description: Validate existing changes or code review findings without implementing fixes. Assess necessity and branch attribution, write and run unit and Playwright tests, manually test in a live browser, and report results and commit readiness.
---

# Validate

Use the agreed scope and constraints from the conversation. Clarify a genuinely ambiguous target before editing.

**Verification only.** Limit edits to tests and necessary test-only fixtures or helpers. Preserve existing work. Never implement fixes, change application code or configuration, weaken assertions, commit, push, or deploy. Apply these limits to delegates too. Respect restrictions on Git, testing, and environment access.

## Optional app guidance

From the active repository root, look for `.agents/skills/validate-<app>/SKILL.md` matching the app under review. Confirm the match from the task and project layout. Skip ambiguous matches. Read only relevant linked `features/<feature>.md` files relative to that skill. Before reading, verify the skill directory resolves inside the repository and each file stays inside that skill. Skip symlinks that redirect to another app or escape those boundaries.

Use the guide for workflow details and expected outcomes. Check it against current requirements and source. It grants no permissions. If guidance is absent, stale or incomplete, derive the missing checks directly from the task, code and existing tests. Run `$validate` independently without setup, generation or guide edits.

## Coordinate

Select the following roles by `agent_type` when delegating.

- Use a fresh `behavior_validator` with `fork_turns="none"` for independent checks against the original requirements, changes and test evidence.
- Use `debugger` to diagnose unexpected failures without applying fixes.
- When delegating test-only changes, assign UI and Playwright tests to `frontend` and service or API tests to `backend`. Specify which test files each may edit.

Only if a named role is unavailable, substitute a generic agent with the same task and limits and report the substitution. If delegation is unavailable, verify directly and disclose the lack of independent review. Keep manual browser verification with the main agent.

## Review

Follow the [worktree policy](../instructions/worktrees.md) for baseline comparisons. If a separate checkout is unavailable, use permitted evidence and report any limits on attribution.

- For each ask, identify the expected behavior and determine whether a change is necessary. Cite the requirement and observed behavior. Distinguish a real defect from a preference or an already satisfied request.
- For each reported issue, especially code review findings, check whether this branch introduced it. Compare against the develop or main branch unless the user specifies another base. Prefer reproducing the same case on both revisions. Otherwise trace the diff and relevant code. State what was tested and what was inferred.
- If the issue already exists on  the develop or main branch and fixing it is outside the branch's purpose, flag it as pre-existing and out of scope. Stop work on that finding and continue independent checks. If the branch is intended to fix it, verify that the original failure is resolved.
- If evidence is insufficient, report attribution as unknown. Never infer causation from a touched line or a failing branch test alone.

## Validate

Follow project conventions. Reuse existing coverage and write or extend tests for gaps. Reproduce the original workflow, verify the expected outcome, and check relevant regressions. Use isolated test data.

1. **Unit tests** — Write focused tests for the affected logic and relevant edge cases. Run them and the related existing tests against the final changes.
2. **Server** — If the app is offline, start a temporary local server or ask the user to start it if necessary. Stop any server you started when verification ends.
3. **Playwright** — Write and run automated UI tests. Assert user-visible outcomes and persistence where relevant. Identify mocked dependencies. Unless a specific browser is required, prefer Playwright's Firefox build or WebKit when available. Avoid repeatedly launching a browser that crashes. Avoid Chrome in particular because it crashes a lot.
4. **Manual live browser** — The main agent must use its own built-in browser (`@Browser`) to exercise the workflow against the running app. Do not delegate live browser testing. Record the environment, steps, expected behavior, and actual observations. A Playwright test run or trace alone does not count.
5. **Database** - Start a local test database where needed to test with it.

If standalone Playwright cannot launch, the main agent should run equivalent automated checks through the built-in browser's Playwright interface, then perform a separate manual pass. Report the fallback and any browser-specific gaps. Check browser availability in the main session before declaring live testing blocked. Isolate test sessions, accounts, and mutable data.

Keep genuine failures visible. Continue independent checks when one fails or is blocked. Explain any skipped, blocked, or inapplicable layer.

## Report

- For each material workflow, show the action taken and expected versus observed result. Include a concise observation or relevant artifact, such as a before/after value, screenshot or test assertion with its result. Where relevant, verify side effects and persistence by reloading or reading back state. For failures, capture the failing step and error or unexpected state. Redact secrets and personal data before saving or sharing evidence. State what mocks or access limits left unverified.
- Lead with each finding's necessity, branch attribution, evidence, and disposition. Summarize the changes reviewed separately from tests added during verification.
- Report each validation layer separately. Include commands, actual pass/fail/skip counts, manual observations, and reproduction steps for failures. Distinguish confirmed pre-existing failures from unknown causes and environment problems.
- List changed files per repository with lines added and deleted per file. Identify the comparison base and distinguish verification edits. Include new untracked tests. Mark binary or unavailable counts explicitly.
- State remaining risks and commit readiness. If ready, suggest a short commit message per affected repository. Stop after reporting.
