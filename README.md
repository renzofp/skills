# Supercodex

Supercodex gives Codex reusable skills and specialist agents for planning,
investigating, implementing and validating changes.

## How to use Supercodex

1. **Install.** On macOS or Linux with Git installed, run `bash install.sh`
   from the Supercodex checkout. Keep it in place. The [installer](#what-the-installer-changes)
   uses only local files and updates global Codex instructions and Git ignores.
2. **Open your project** in a fresh Codex chat. Work from the repository you
   want to change. No per-project setup is required.
3. **Type a skill name and your request** in chat. Start anywhere. For a bug,
   send these prompts one at a time, agreeing on the fix before `$attack`.

```text
$inspect Can a real caller trigger duplicate search results?
$attack Implement the pagination fix we agreed on.
$validate Confirm paging returns each result once, including after reload.
```

Already have a change? Go straight to `$validate`. For unattended work after
agreeing on a fix, try `$overnight Implement and validate the agreed pagination fix.`

## Choose a skill

| Skill | When to use it |
| --- | --- |
| [`$inspect`](inspect/SKILL.md) | Investigate a report read-only. Check the cause, impact and proposed remedy. |
| [`$attack`](attack/SKILL.md) | Implement an agreed change, review it independently and run unit tests. Leave browser checks to validation. |
| [`$review`](review/SKILL.md) | Generate a human review guide with prioritized diffs, callers, side effects and a checklist for your IDE. |
| [`$recheck`](recheck/SKILL.md) | Review existing code against updated rules without edits or tests. |
| [`$validate`](validate/SKILL.md) | Check branch attribution and behavior with tests, Playwright and manual browser checks. May edit tests, never application code. |
| [`$overnight`](overnight/SKILL.md) | Run attack and validation unattended, with at most one correction and revalidation round. |
| [`$create-validation-skill`](create-validation-skill/SKILL.md) | Preview apps or generate validation guides and feature maps for one or more apps. |
| [`$correct`](third-party-skills/correct/SKILL.md) | Investigate repeated corrections or ineffective instructions and propose prevention. Starts read-only. |
| [`$grill-me`](third-party-skills/grill-me/SKILL.md) | Refine a plan in chat. |
| [`$grill-with-docs`](third-party-skills/grill-with-docs/SKILL.md) | Refine a plan and record terminology and decisions in the project. |
| [`$grilling`](third-party-skills/grilling/SKILL.md) | Run the interview and spec approval workflow shared by both grilling skills. |
| [`$domain-modeling`](third-party-skills/domain-modeling/SKILL.md) | Clarify vocabulary and maintain glossaries and decision records. |

Open the Markdown guide alongside your IDE diff. `$review` defaults to
`.supercodex/reviews/<branch-slug>.md`. Check whether the file is ignored
before staging changes. Refreshes preserve notes and reopen affected items.

```text
$review
$review against main
$review since last review
```

After a rule change, try `$recheck Review the pagination implementation against the updated query guidelines.`

Invoke `$correct` explicitly for a specific correction, a history review or an
instruction audit. It asks before changing anything.

```text
$correct We keep adding retries when the server isn't ready. How can we prevent that?
$correct Review this project's last five available Codex chats for recurring mistakes.
$correct Check whether our review instructions conflict or duplicate each other.
```

## Project validation

**`$validate` works without setup.** To teach it recurring workflows, use
`$create-validation-skill`. It targets **one app by default**.

```text
$create-validation-skill Map pagination and empty results in the search app.
```

For a workspace, choose one of these prompts.

**Discovery only** lists apps, proposed paths and skipped or blocked targets
without writing files or running apps.

```text
$create-validation-skill Preview all apps under ~/projects. Don't write anything.
```

**Batch** starts with a numbered list and asks which apps to include before
writing anything. Reply with numbers (`1, 3`), app names, `all`, `new only`
or `cancel`. You can also select directly from a recent discovery preview.

```text
$create-validation-skill Create validation skills for all apps under ~/projectsplus.
```

Only selected apps get guides. The summary lists results and blockers per app.

Review and version each `.agents/skills/validate-<app>/` directory at the
owning repository root. A monorepo can have several. Each contains `SKILL.md`,
`agents/openai.yaml` and `features/*.md` maps. Rerun for affected workflows
when they change.

`$validate` (including inside `$overnight`) uses the matching guide and relevant
maps automatically. It checks them against current requirements and code,
skips ambiguous matches and fills gaps from source and tests. It never creates
or updates guides. Reports show the action and observed result, such as a
saved preference surviving reload.

## Coordination and permissions

Edit [role definitions](agents/) here. Skills can fall back to generic agents.
See [delegation](instructions/delegation.md) for role selection and review.
`context_explorer` requires a separate jbcontext setup.
Use one [living handoff](instructions/working-agreements.md#living-handoffs)
for overnight runs and substantial work that would be costly to resume.

Stay in the current checkout by default. Get explicit approval before creating or
removing a [worktree](instructions/worktrees.md), even overnight. No skill grants
Git or deployment permissions.

## What the installer changes

| Destination | What changes |
| --- | --- |
| `~/.agents/skills/` | Links all top-level skills and five third-party adaptations. |
| `~/.codex/agents/` | Installs the seven [role definitions](agents/) as regular TOML files. |
| Global `AGENTS.md` or nonempty `AGENTS.override.md` | Appends one reference to the [working agreements](instructions/working-agreements.md) and [delegation policy](instructions/delegation.md). |
| Global Git ignore file | Adds `.supercodex/handoffs/` once. Tracked files stay tracked. |

`CODEX_HOME` overrides `~/.codex`. The installer respects global
`core.excludesFile`, falling back to `$XDG_CONFIG_HOME/git/ignore` or
`~/.config/git/ignore`. Setting the file to `/dev/null` skips this step.

### Updating skills and agents

**Edit roles in [agents/](agents/)**, then rerun `bash install.sh` and restart
Codex. Linked roles can appear in the catalog but fail to launch. The installer
replaces links pointing to these definitions and adopts identical copies.
It records installed hashes in `$CODEX_HOME/.supercodex-agents` to refresh
unchanged copies safely. If a local edit or unrelated link conflicts, installation
stops before making changes. Compare the files, merge any wanted changes into
Supercodex, then move the conflicting file aside and rerun.

To add just `$review` to an existing installation, run `bash link.sh review`
from this checkout and open a fresh chat.

Linked skill edits take effect without reinstalling. Rerun after adding or
renaming skills or roles. Check for obsolete files and links after renames.
Only known broken legacy `verify` links are retired automatically.

Optional flags
`--git-rules` and `--linus /absolute/path/to/linus` can be combined. The latter
links the Linus checkout's `.agents/toolkit` to Supercodex.

## Optional Git rules

Review [git.rules](rules/git.rules), run `bash install.sh --git-rules` and
restart Codex. This links the file into `~/.codex/rules/`.

Outside the sandbox, [Codex rules](https://developers.openai.com/codex/rules/)
forbid the `git reset --hard` prefix and prompt for listed commands such as
`git push` and `git reset --soft`. Prefixes like `git -C repo push` differ.
Project restrictions still apply. Check a match without executing Git.

```sh
codex execpolicy check --rules rules/git.rules -- git push origin main
```

## Third-party skills and attribution

[`$correct`](third-party-skills/correct/SKILL.md) adapts
[Lauren Tan’s (@poteto) pstack skill](https://github.com/cursor/plugins/blob/main/pstack/skills/correct/SKILL.md),
© 2026 Lauren Tan, under the [MIT license](third-party-skills/correct/LICENSE).
Supercodex separates investigation from approved changes and leaves lint and CI
setup to the project.

The four planning adaptations of [Matt Pocock’s skills](https://github.com/mattpocock/skills),
© 2026 Matt Pocock, retain the [MIT license](third-party-skills/LICENSE).
They use sibling skills, explicit spec approval and project documentation paths.
Edit them here. Compare with [upstream 61703f8](https://github.com/mattpocock/skills/tree/61703f8f71d668e40369940cc95e0d758d02e67b/skills).
`skills-lock.json` records three original imports. Its hashes predate customization.
