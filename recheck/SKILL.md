---
name: recheck
description: Review an existing implementation against current or updated project rules, instructions and conventions. Use for a read-only reassessment after guidance changes.
---

# Recheck

Stay read-only. Report in chat without editing files, running tests or applying fixes.

Use the implementation named by the user or clear from the conversation. Ask if the target is ambiguous. Keep the review within that scope.

- Reread the relevant instructions and any rules the user identifies. Resolve precedence, directory scope and exceptions. If the user names specific changes, focus on those.
- Compare the actual code with the rules that apply today, including code written before a rule changed. Respect limits such as “new code only.” A current mismatch alone says nothing about whether the original author made a mistake.
- Distinguish demonstrated bugs from convention violations. Keep optional preferences separate. Flag missing guidance or checks that need runtime evidence.

For each finding, cite the rule and the affected file and line, explain the consequence and suggest the smallest correction. If nothing conflicts, say what you checked and note any gaps.
