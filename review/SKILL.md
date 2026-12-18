---
name: review
description: Create or refresh a Markdown reading guide for a human reviewing a PR, branch or diff in an IDE. Use for a walkthrough of what changed, before-and-after code, caller impact, potential side effects and where to focus review time.
---

# Review

Help a human understand the change alongside the full IDE diff. Prioritize decisions that deserve scrutiny even when the code is correct. Review priority is independent of defect severity and merge readiness.

Inspect read-only except for the requested guide. Respect project restrictions. Leave source, Git state, ignore rules and external systems untouched. Do not run tests or publish a review.

## Establish the comparison

Use the requested target and base, otherwise the current branch and its known PR target, then local `develop` or `main`. For Git branches compare the merge base to the reviewed tip (`git diff base...HEAD`). Keep unrelated working changes out. Identify any explicitly included local changes separately. If Git is unavailable or prohibited, use supplied evidence and state limits. Ask only if the target or comparison remains ambiguous.

Record repository, branch, base ref, comparison commit and reviewed tip with resolvable IDs. Give file count and additions/deletions split by production and tests where available. Read any previous guide before writing.

## Decide what deserves attention

- Start with the user's goal or ticket and the previous behavior. Trace the changed path from real entry points through direct and indirect callers to observable results. Check relevant unchanged dependencies such as signals, overrides, shared queries, jobs and external consumers. Distinguish verified paths from possible ones.
- Rank by consequence and reach. Consider data loss, external effects, permissions, failure recovery, concurrency, transaction boundaries, frequency and how hard mistakes are to detect or reverse. A single irreversible write may outrank a widely used helper. Avoid guessing traffic or treating diff size as risk.
- Group by behavioral decision across files. Explain enough domain context to follow the flow. Use a short call tree when it clarifies hidden effects. Identify behavior outside the stated goal without assuming it is a bug.

## Write for a split editor

Start with a brief explanation of what used to happen, what happens now and why. Give a prioritized Markdown task list with stable, descriptive review topics. For large changes suggest what to read in roughly 5, 15 and 30 minutes. Keep small changes proportionate.

For each important decision:

- Link to the current source relative to the guide's directory. Include the exact symbol and line range in visible text for IDEs without line navigation. Verify paths and positions. For deleted code cite the prior revision and location.
- Show the decisive change inline. Use a short actual unified `diff` hunk for edits, paired **Before** and **After** excerpts for rewrites, or a focused excerpt and its call site for new logic. For removals show the previous code and what now handles its responsibility. Copy from the compared revisions. Label omissions outside fences, keep separated excerpts separate and redact secrets. Never invent missing code.
- Explain why this deserves attention, which callers or workflows are affected, what could go wrong and what to verify. Give concrete review questions tied to inputs, invariants or side effects. Link decisive test assertions and distinguish coverage inferred from source from observed results.

Finish with what can be skimmed and why, plus material gaps. Avoid reproducing the whole patch or repeating the checklist in prose.

## Save and refresh

Save `<branch-slug>.md` directly in the target project's root unless the user specifies another path. Sanitize the branch into a single filename and check for collisions. Never overwrite an unrelated file. Flag an unignored output. If writing is prohibited, provide the guide in chat.

Refresh the guide at the destination. If it is absent, use a matching legacy guide in `.supercodex/reviews/` as the starting point, rebase relative links for the new location and leave the original intact.

On reruns compare the prior tip with the current tip and check for base changes. For `since last review`, lead with the delta and refresh affected sections in place. Preserve human notes and checked items for unchanged behavior. Reopen affected topics when callers, dependencies, contracts or implementation change and explain why. Label removed topics and keep their notes. Never mark an item reviewed on the human's behalf. If history or a prior snapshot is missing, state the gap and use a full comparison. Preserve uncertain progress as needing confirmation.

In chat link the guide, name the first places to read and mention significant reopened items or limitations. Keep the walkthrough in the file.
