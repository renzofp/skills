---
name: plan
description: Create or revise an implementation plan for an agreed change. Work through technology and schema choices with the user, then sequence dependencies and define work packages.
---

# Plan

Use the current request and existing evidence. No prior skill is required.
Limit writes to planning documents and any required handoff. Do not implement,
run tests or reproductions, or start execution.

## Ground the approach

Read the relevant specification, decisions and prior plan. Link authoritative
sources. Ask only about gaps that materially affect the design. Reopen settled
decisions only when new evidence warrants it.

Trace the affected path through real callers, interfaces, storage and tests.
Cite decisive files and symbols. Identify what already works, what can be
reused and which assumptions remain unverified.

Recommend the smallest complete approach. Compare alternatives only where
the tradeoff matters. Surface relevant compatibility, data integrity, failure
recovery and rollout constraints.

## Agree on the technical design

Interview the user when material decisions remain. Skip settled topics and
use project conventions for routine details. Consider architecture, interfaces,
security, concurrency, performance and operating costs where relevant.

For new projects, propose a coherent technology stack. For existing projects,
explain why any departure, substantial dependency or new infrastructure is
worth its cost. Let the user choose among viable approaches.

For material database work, design the actual schema with the user. Show
proposed tables and their purpose, or a before-and-after comparison of affected
tables. Include column names, types, nullability, defaults, primary and foreign
keys, uniqueness, checks and relevant indexes. Show how tables relate, including
cardinality, optionality, join tables and deletion rules. Use a diagram when
helpful. Explain effects on existing records, migrations and compatibility.

In each round, group and number the questions whose prerequisites are settled.
Offer a concrete recommendation the user can accept with “yes” or adjust.
Explain meaningful alternatives and consequences. Invite changes to the tables,
columns and relationships themselves. Wait for answers before resolving dependent
choices, then show the revised proposal and flag any new conflicts.

When an interview was needed, present the consolidated design, including the
revised schema where applicable, for explicit user confirmation. Keep dependent
work packages provisional until confirmed. Design confirmation is separate
from final plan approval and grants no implementation permissions.

## Order the work

For a small change, give the proposed edit, affected callers and verification.
Treat a plan as substantial when sequencing, coordination, risk or resuming
later makes a durable record useful, even for a change in one file.

For substantial work, define stable work packages such as WP-01. Give each
a concrete outcome, acceptance criteria or references, affected components,
likely ownership, dependencies and checks with expected results. Include
contracts and invariants other packages rely on. Keep coupled edits together.
Identify independent work only where ownership and dependencies permit it.

On revision, check current code and completed work against changed assumptions.
Preserve unaffected IDs, decisions and human notes. Explain what changed,
which completed work needs rechecking and which decisions need renewed approval.

## Challenge the plan

Follow the [delegation policy](../instructions/delegation.md). Keep assignments
read-only. Use `architect` for cross-cutting design. For complex plans, have
fresh `change_auditor` and `behavior_validator` agents independently challenge
scope and requirements coverage. Include `security_reviewer` for sensitive
trust or access changes. Resolve findings against the evidence. Check that
each agreed outcome has a verification step and dependencies can be met in order.

## Save and present

Honor explicit save, destination and chat-only instructions first. Chat-only
means no file writes. Otherwise keep small plans in chat and automatically
save substantial plans in the active project, even while awaiting approval.

Refresh the same plan in place when saving revisions. For new plans use the
project's established planning location or fall back to
`.supercodex/plans/<task-slug>.md` under the project root. Avoid unrelated
file collisions. If writing is prohibited or fails, give the plan in chat
and state why it was not saved. Keep execution progress in the
[living handoff](../instructions/working-agreements.md#living-handoffs).

Link any saved plan. Summarize the approach, risks and first executable step
for `$attack` or `$overnight`, or explain what blocks it. Distinguish proposed
from approved decisions. Request approval once blockers are resolved and stop.
Approval of a plan alone grants no execution permissions.
