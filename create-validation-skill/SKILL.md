---
name: create-validation-skill
description: Create or refresh a validation skill and feature maps for one app by default. On explicit request, preview apps read-only or generate guides in batch across a workspace.
---

# Create a validation skill

## Choose the mode

- **Single app (default).** Identify one app from the request, manifests and existing skills. Ask if ambiguous. A parent folder alone never implies batch generation.
- **Discovery only.** For a preview, dry run or no-write request, inventory the requested scope and stop. This takes precedence over generation. Use read-only inspection only. Never write files (including handoffs), run project code, launch apps or perform smoke checks.
- **Batch.** Generate or refresh guides only when explicitly asked for multiple apps or all apps under a folder. Respect named targets and exclusions. Clarify an unclear scope before writing.

## Inventory for discovery and batch

1. Inspect the requested scope read-only. Find repository roots, including nested repositories and independently runnable apps in monorepos. If the owning repository root is outside the requested folder, report the app as blocked unless that root is also authorized. Skip symlinked directories, dependencies, virtual environments, build output, caches and archived projects. Deduplicate by real repository and app path.
2. Follow each project's instructions and permissions. Confirm runnable apps from manifests, launch tasks and entry points. A manifest alone is insufficient. Match existing guides by app identity and preserve their names. Apply the output checks below before reading guides. Block ambiguous ownership, escaping paths and conflicting output names for all affected apps.
3. Present a numbered list grouped by repository. Show each app, proposed guide path and action (create or review for refresh). List skipped and blocked targets separately with reasons and any coverage gaps. **Discovery ends here.**

## Select apps for batch generation

Keep the inventory read-only. Before writing, ask which eligible apps to include. Recommend a selection with a brief reason. Accept numbers, unambiguous names, all eligible apps, new guides only or cancel. Wait for an explicit selection, even when the initial request says “all”. If input is unavailable, return the preview and stop.

Reuse a recent preview when the user selects from it. Recheck the selected targets, paths and actions before writing. Clarify ambiguous choices or changed mappings. Never add newly discovered apps to a confirmed selection or refresh existing guides under “new only”.

Process only selected apps using the steps below. When permitted, parallelize independent investigations in bounded groups using `frontend` for UI and `backend` for services or CLI apps. Give each delegate its project constraints and read-only scope. Investigate directly when unavailable. The coordinator owns writes. Continue past blocked apps.

## Check each target

Follow project instructions and permissions. Resolve the app's real repository root. In a monorepo, use a distinct skill per app at that root. Never create a workspace registry.

- Write only to this repository's `.agents/skills/validate-<app>/`. Never write to shared or global skill directories.
- Use stable lowercase alphanumeric app and feature slugs with single internal hyphens. Keep the full skill name under 64 characters.
- Before reading or writing output, reject traversal and check every component below the real root through the final file. Reject all symlinks, including dangling links. Stop on unrelated name collisions.
- Read existing files first. Patch only evidence-backed changes. Preserve manual edits, unrelated maps and metadata. Report unresolved conflicts without overwriting them.

## Investigate

- Verify setup against task definitions, entry points, runtime configuration, fixtures and focused tests. Identify the working directory, dependencies, safe local mode, readiness signal and interaction tools.
- Trace requested workflows through implementation to observable results. If none are specified, pick a few central user goals from navigation, routes or public commands. Group by goal across layers.
- Cite repository-relative paths and symbols. Separate source-derived instructions from observations. Identify missing evidence. Never guess commands, ports, accounts or outcomes. Use variable names and synthetic examples only. Exclude secrets, private data and machine-specific paths.
- You may smoke-check a documented local path only when safe, available, authorized and isolated. Inspect side effects first, bound the wait and clean up only resources you created. Generation grants no permission to install, migrate, contact external services or mutate shared data.

## Write the local skill

Fill in `SKILL.md` with project details. Keep common procedures here and load relevant maps on demand.

```markdown
---
name: validate-<app>
description: "Validate <app name> workflows using <supported surfaces and project tools>."
---

# Validate <app name>

Respect project instructions and current permissions. Verify the requested behavior without implementing fixes. Use isolated data and redact sensitive evidence.

## Launch
Give the working directory, prerequisites, exact startup sequence, safe target and how to reuse an existing instance.

## Doctor
Check dependencies, identity of the target, readiness and fixture availability. Explain common failure signals and when to stop.

## Drive
Choose the requested workflow below. Describe how to operate the available UI, API or CLI and run focused checks.
- [<User goal>](features/<feature>.md) — <when to use this map>

## Evidence
Record the environment, steps, expected and actual outcomes, relevant artifacts and any mocked dependencies. Separate passes, failures, blocked and untested cases.

## Cleanup
Give exact steps to release resources and reverse isolated changes made by this run, including after failure. Leave existing sessions and data intact.
```

For each covered goal, write `features/<feature>.md` and link it from Drive.

```markdown
# <User goal>

- Start with <role, safe data, entry point and required state>.
- Follow <ordered actions with actual controls or inputs> and verify <observable result, including persistence where relevant>.
- Check <meaningful boundary or failure case> and expect <specific outcome>.
- Capture <decisive evidence> and undo <feature-specific changes>.
- See <implementation and focused test paths, commands and known gaps>.
```

Set explicit invocation in `agents/openai.yaml` with matching names. Escape substituted values for YAML in both templates, including double quotes and backslashes.

```yaml
interface:
  display_name: "Validate <app name>"
  short_description: "Check <app name> workflows and report evidence"
  default_prompt: "Use $validate-<app> to verify the requested workflow and report the evidence."
policy:
  allow_implicit_invocation: false
```

Verify both metadata blocks decode as intended with an existing YAML parser. If unavailable, report the gap without installing dependencies.

Recheck names, metadata, link targets, path containment and commands against the repository. Report the local skill path, invocation, covered goals, checks actually run and remaining gaps.

For batch, group results by repository and app. Include totals for created, updated, unchanged, skipped and blocked apps, with reasons for skips or blockers. Flag partial writes and unscanned areas.
