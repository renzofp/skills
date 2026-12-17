# Optional Git worktrees

Use the current checkout by default. Never create or remove a worktree without
explicit user approval for that operation and target. Approval to create one
does not authorize removal. A skill invocation, unattended run, handoff or
completed task grants neither permission. Respect stricter project Git rules.

## Choosing a checkout

- Keep inspection, planning and ordinary implementation in the current checkout.
- Suggest a dedicated worktree for independent parallel work or before an
  overnight run when sharing the checkout could interfere with other edits.
- For validation, suggest a separate baseline checkout only when comparing the
  same case across revisions would resolve a meaningful uncertainty.
- If approval is missing, continue in the current checkout when safe and within
  scope. If isolation is required, defer dependent work and report the blocker.
  Never switch branches or stash changes to work around missing approval.

## Operating safely

- Only the coordinator may manage worktrees. Identify the repository, intended
  path and base revision before creation. Keep related agents in the same task
  checkout and identify any approved comparison checkout separately.
- Check dependencies, local settings, databases, queues, ports and other shared
  resources before running concurrent services or tests. Separate directories
  alone do not isolate runtime state.
- In the living handoff, record checkout paths, base revisions and any local
  changes included at the start. Verify the checkout and current state on resume.
- Leave the worktree in place at completion. Never automatically branch, commit,
  merge, push or clean up. Even with removal approval, stop if changes, untracked
  files, ignored handoffs or unpreserved commits could be lost, or if safety
  cannot be verified. Never force removal.
