# Maintaining Supercodex

- Keep shared policy in [instructions/](instructions/), role settings in
  [agents/](agents/) and workflow steps in each skill's `SKILL.md`.
- Use `<name>/` for original skills and `third-party-skills/<name>/` for
  adaptations. Preserve upstream credit and licensing.
- Match the frontmatter name to the folder. Describe when to invoke the skill.
  Keep `agents/openai.yaml` consistent and preserve invocation policy unless asked.
- Respect the target project's permissions. Use relative resource links, document
  dependencies and keep standalone workflows usable without optional integrations.
- When adding, renaming or removing skills, update the [catalog, examples and
  installation instructions](README.md).
