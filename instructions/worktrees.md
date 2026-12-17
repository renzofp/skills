# Optional Git worktrees

Use the current checkout by default. Only the coordinator may manage worktrees.
**Creation and removal each require explicit user approval for that operation
and target.** Skills, unattended runs, handoffs and task completion grant no
approval. Respect stricter project Git rules.

## Choosing a checkout

- Keep inspection, planning and routine implementation in the current checkout.
- Suggest isolation before parallel or overnight work that could interfere with
  other edits. Suggest a baseline checkout only for a meaningful comparison.
- Without approval, continue safely in place or defer work requiring isolation
  and report the blocker. Never switch branches or stash to bypass approval.

## Operating safely

- Identify the repository, target path and base revision before creation. Keep
  related agents in one task checkout. Identify any comparison checkout separately.
- Before concurrent runs, check dependencies, settings, databases, queues, ports
  and other shared resources. Worktrees alone do not isolate runtime state.
- Record checkout paths, base revisions and initial local changes in the
  [living handoff](working-agreements.md#living-handoffs). Verify state on resume.
- Leave worktrees in place. Never automatically branch, commit, merge, push or
  clean up. Even with removal approval, stop if safety is uncertain or removal
  could lose changes, untracked files, ignored handoffs or unpreserved commits.
  Never force removal.
