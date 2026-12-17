---
name: create-validation-skill
description: Create or refresh an app-specific validation skill and linked feature maps in the active project. Use when explicitly asked to teach future agents how to run and exercise that app.
---

# Create a validation skill

## Identify the target

Follow the active project's instructions and permissions. Resolve the real repository root from the workspace and identify the app from the request, manifests and existing skills. Ask if multiple targets remain plausible.

Write only under `.agents/skills/validate-<app>/` in that repository. Never write to the shared skill library or a global skills directory. Use stable lowercase alphanumeric slugs with single internal hyphens for app and feature names. Keep the full skill name under 64 characters.

Before reading existing output or writing, check each path component including the final file. Reject traversal and any symlink in the output path below the real repository root, including dangling links. Stop on an unrelated name collision. Read existing files first and patch only evidence-backed changes. Preserve manual edits, unrelated maps and metadata. Flag unresolved conflicts without overwriting them.

## Investigate

- Trace documented setup through actual task definitions, entry points, runtime configuration, fixtures and focused tests. Identify the working directory, dependencies, safe local mode, readiness signal and available interaction tools.
- Start with requested workflows. Otherwise select a small set of central user goals from navigation, routes or public commands. Trace each through its implementation to an observable result. Group by user intent across layers.
- Cite repository-relative paths and relevant symbols. Label source-derived instructions separately from observed results. Mark unknowns with the missing evidence. Never guess commands, ports, accounts or expected outcomes. Use variable names and synthetic examples only. Keep secrets, private data and machine-specific paths out of all output.
- Optionally smoke-check a documented local path when authorized and isolated. Inspect side effects first, bound the wait, and clean up only resources you created. Skip unsafe or unavailable checks. Generation grants no permission to install, migrate, contact external services or mutate shared data.

## Write the local skill

Use this outline for `SKILL.md`. Replace prompts with concrete project details. Keep shared procedures here and load only the relevant maps on demand.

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

Use an existing YAML parser to verify the generated `SKILL.md` frontmatter and `agents/openai.yaml` decode to the intended values. If none is available, report the gap without installing dependencies.

Recheck names, metadata, link targets, path containment and commands against the repository. Report the local skill path, invocation, covered goals, checks actually run and remaining gaps.
