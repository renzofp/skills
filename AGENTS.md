# Maintaining this skills library

These instructions apply when editing this repository. Put instructions that other projects need in the relevant skill's `SKILL.md`.

- Keep original skills in `<name>/SKILL.md` and adapted skills in `third-party-skills/<name>/SKILL.md`. Preserve upstream attribution and licensing. Match the frontmatter name to the folder and describe when to use the skill.
- Keep `agents/openai.yaml` consistent with the skill's name, behavior and invocation policy. Preserve explicit invocation unless asked to change it.
- Use relative paths for bundled resources. Avoid machine-specific paths and document any required tools or dependencies.
- Respect the consuming project's instructions and permissions. Keep each skill focused and independently usable.
- Update the [README](README.md) catalog, examples and installation instructions when adding, renaming or removing skills.
