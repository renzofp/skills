# Supercodex

Reusable skills for working across projects. Invoke a skill explicitly in a Codex chat in the project you want to work on.

| Skill | When to use it |
| --- | --- |
| [`$inspect`](inspect/SKILL.md) | Investigate reports and review comments read-only. Assess the evidence, impact and proposed fix before deciding what to change. |
| [`$attack`](attack/SKILL.md) | Once you've agreed on a solution, implement it with subagents, review the changes, run unit tests and assess commit readiness. |
| [`$create-validation-skill`](create-validation-skill/SKILL.md) | Create or update a validation guide and feature maps in the current app's repository. |
| [`$overnight`](overnight/SKILL.md) | Run `$attack` and `$validate` unattended, then fix confirmed in-scope findings and recheck the changes. |
| [`$validate`](validate/SKILL.md) | Check existing changes or review findings, determine whether the branch introduced an issue and assess commit readiness. Run unit tests, Playwright and manual browser checks. This skill can add tests but leaves application code untouched. |
| [`$grill-me`](third-party-skills/grill-me/SKILL.md) | Refine a plan through an interview in chat. |
| [`$grill-with-docs`](third-party-skills/grill-with-docs/SKILL.md) | Refine a plan while recording terminology and decisions. |
| [`$grilling`](third-party-skills/grilling/SKILL.md) | Run the shared interview and specification workflow. |
| [`$domain-modeling`](third-party-skills/domain-modeling/SKILL.md) | Clarify terminology and maintain glossaries and decision records. |

## Examples

```text
$inspect Copilot says an empty page can skip records. Can that happen through a real caller?
$attack Implement the pagination fix we agreed on.
$overnight Implement and verify the agreed pagination fix while I'm away.
$create-validation-skill Map the search app's pagination and empty results workflows.
$validate Confirm that paging through results shows no duplicate rows.
```

## Project validation

Run `$create-validation-skill` in the target repository. It keeps the app guide at
`.agents/skills/validate-<app>/SKILL.md` and links user workflows under
`features/` beside it. Keep these files with the app. Rerun the generator for
affected workflows when the app changes.

`$validate` works on its own. It uses matching local guidance when available
and reports evidence of the action and its outcome. For example, after saving
a preference, reload and check that the new value persists.

## Subagents

[agents/](agents/) is the source of truth for `architect`, `frontend`, `backend`,
`debugger`, `behavior_validator`, `change_auditor` and `security_reviewer`.
Edit the TOML files here. The skills also work without these specialists.
The optional `context_explorer` comes from a separate jbcontext setup.

## Optional worktrees

Supercodex uses the current checkout by default. The [worktree policy](instructions/worktrees.md)
requires separate explicit approval for creation and removal, including during
`$overnight`. No installer flag is needed.

## Install on macOS or Linux

Run from the checkout root. No Linus checkout is required. This adds a reference
to your global Codex instructions and links the contents described below.

```sh
bash install.sh
```

The installer uses only local files. It links all nine shared skills into `~/.agents/skills/` and roles into
`~/.codex/agents/`. It adds one reference to the [working agreements](instructions/working-agreements.md)
and [delegation policy](instructions/delegation.md) in the active global
`AGENTS.md` or nonempty `AGENTS.override.md`. Existing content stays in place.
`CODEX_HOME` overrides the Codex directory. Run from a stable location and
start a fresh chat after installing. Re-run to pick up new roles or skills.

The installer requires Git and adds `.supercodex/handoffs/` once to your global
ignore file. It uses `core.excludesFile` when configured, otherwise
`$XDG_CONFIG_HOME/git/ignore` or `~/.config/git/ignore`. It leaves repository
files and Git settings alone. An explicit `/dev/null` disables this step.
Already tracked handoffs remain tracked.

Use `--linus /absolute/path/to/linus` to set up that checkout's local
`.agents/toolkit` reference. Combine it with `--git-rules` if desired.

## Planning skills and attribution

The four skills in [third-party-skills/](third-party-skills/) are local adaptations
of [Matt Pocock’s skills](https://github.com/mattpocock/skills), © 2026 Matt Pocock,
distributed under the [MIT license](third-party-skills/LICENSE). They use local
sibling skills, explicit specification approval and project-specific documentation
locations. Edit these files directly. The installer never fetches upstream changes.

For future comparisons, see [upstream revision 61703f8](https://github.com/mattpocock/skills/tree/61703f8f71d668e40369940cc95e0d758d02e67b/skills).
The historical `skills-lock.json` records three original imports. Its hashes do
not describe the customized files.

## Optional Git rules

Use `bash install.sh --git-rules` to also link [rules/git.rules](rules/git.rules)
into `~/.codex/rules/`. Restart Codex to load rules. Existing regular files are
never replaced. Review the rules before opting in.

Outside the sandbox, these [Codex rules](https://developers.openai.com/codex/rules/)
forbid the `git reset --hard` prefix and request approval for other listed
commands such as `git push` and `git reset --soft`. They do not
cover every Git invocation. For example, `git -C repo push` has a different
prefix. Project restrictions still apply. Check a match without executing Git:

```sh
codex execpolicy check --rules rules/git.rules -- git push origin main
```
