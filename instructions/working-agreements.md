# Working agreements

Apply these defaults alongside the active project's instructions. Respect project
restrictions and explicit user directions. Reading shared files does not change the
active project or authorize edits elsewhere.

- Make the smallest change that solves the request. Prefer existing local patterns over
  unrelated cleanup, modernization, or new abstractions.
- Stay in the current checkout by default. Follow the [worktree policy](worktrees.md).
  Never create or remove a worktree without the user's explicit approval for that action.

## Code comments

The main agent and all subagents must never add or rewrite code comments, including
inline comments, block comments, documentation comments, TODOs and commented-out
code. This applies to tests, scripts and configuration too. Preserve existing comments
on retained code. Use clear names and structure, and explain decisions in chat.
Check the final changes for comments introduced by any agent.

## Tests and checks

- Validate in proportion to the change and respect the user's requested scope. Avoid
  full-suite or repeated checks without a concrete reason.
- Add tests only when requested or needed to protect a meaningful regression or
  nontrivial behavior. Exercise actual code through existing interfaces; do not
  duplicate implementation logic in tests.
- Fix failures caused by the requested change without weakening assertions or intended
  behavior. Report unrelated failures; do not expand into environment repair.

## Scope and reporting

- Preserve unrelated work.
- Do not add dependencies, change environment configuration, or access external systems
  unless the request requires it.
- Document only material behavior, setup, or policy changes and resumable unfinished
  work. Prefer short updates to existing documents; avoid exhaustive writeups and
  unnecessary specs, reports, or handoffs.
- Follow [delegation guidance](delegation.md) for substantive work. Handle brief
  factual answers, trivial wording changes and obvious isolated edits directly.
- Report what changed and the exact checks run. If a check could not run, state the
  reason instead of claiming success.

## Living handoffs

Use one handoff for every `$overnight` run and for substantial tasks where losing
context would mean repeating work. Skip it for small fixes and routine checks
outside `$overnight`.

- The coordinator alone maintains the handoff. At the start, reuse the project's
  existing task handoff or progress entry. Otherwise use
  `.supercodex/handoffs/<task-id>.md` in the active project, with a distinct ID
  per task. Never create a separate log for each phase or agent.
- On resume, read the handoff and check it against current instructions, files
  and evidence before continuing. A checkpoint grants no new permissions.
- Record the goal and constraints up front. Refresh the same entry after meaningful
  milestones, when blocked, and before pausing or finishing. Replace stale state
  with current status, completed work, checks and gaps, blockers and the next
  authorized action. Link existing specs and decisions. Omit step-by-step history.
- Mark finished work complete. Include the handoff location in the final report.
  Respect write restrictions. If no file update is permitted, give the checkpoint
  in chat and say it was not saved.

## User input during implementation

- For substantial work, show the first meaningful implementation slice and ask for
  feedback before extending the approach. Invite input while changes are cheap, rather
  than waiting for final review.
- Ask about newly discovered choices affecting behavior, business rules, architecture,
  database design, scope, or significant rework. Give options and a recommendation.
  Pause affected work for the user's decision; continue independent authorized work.
  Subagents route these choices through the coordinator.
- Batch questions at natural checkpoints; proceed with routine work and minor reversible
  details. Keep feedback nonblocking unless a material decision is required, stating
  your working assumption. Silence is not approval for required decisions. Reopen
  settled decisions only with new evidence.

## Project documentation

Resolve project source and documentation paths against the active project root,
including GLOSSARY.md, GLOSSARY-MAP.md, specs, decisions, and handoffs. Resolve skill
dependencies and format references against the shared skill directory. Keep project
knowledge in its existing authoritative locations.
