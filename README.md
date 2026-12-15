# Codex skills

Reusable skills for working across projects. Invoke a skill explicitly in a Codex chat in the project you want to work on.

| Skill | When to use it |
| --- | --- |
| [`$inspect`](inspect/SKILL.md) | Investigate reports and review comments read-only. Assess the evidence, impact and proposed fix before deciding what to change. |
| [`$attack`](attack/SKILL.md) | Once you've agreed on a solution, implement it with subagents, review the changes, run unit tests and assess commit readiness. |
| [`$verify`](verify/SKILL.md) | Check existing changes or review findings, determine whether the branch introduced an issue and assess commit readiness. Run unit tests, Playwright and manual browser checks. This skill can add tests but leaves application code untouched. |

## Examples

```text
$inspect Copilot says an empty page can skip records. Can that happen through a real caller?
$attack Implement the pagination fix we agreed on.
$verify Confirm that paging through results shows no duplicate rows.
```

## Install on macOS or Linux

From the root of this checkout, link each skill into your user-level Codex skills directory. This makes the skills available across projects.

```sh
mkdir -p "$HOME/.agents/skills"
for skill in inspect attack verify; do
  target="$HOME/.agents/skills/$skill"
  if [ -e "$target" ] || [ -L "$target" ]; then
    echo "Skipping existing path: $target"
  else
    ln -s "$PWD/$skill" "$target"
  fi
done
```

Edits in this checkout are visible through the links. If you move the checkout, inspect any skipped links with `ls -l ~/.agents/skills` and remove only the stale symlinks before rerunning the commands.
