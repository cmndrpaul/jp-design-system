# JPDS repository guidance

Use [DESIGN_SYSTEM.md](DESIGN_SYSTEM.md) as the design standard and [SKILL.md](SKILL.md) as the agent workflow. When editing JPDS, keep supporting references and the [checklist](checklist.md) aligned with the standard. Keep `tokens.css` framework-independent and validate any changed token names against their documented uses.

When applying JPDS in a project, follow explicit project requirements and existing stack conventions. Inspect the existing UI before changing it. Preserve working behavior, limit edits to the requested scope, and reuse established components and tokens. Propose context-specific colors and typography when unspecified. During planning, assign appearance values in the project theme using the [token contract](tokens.css). Use the [checklist](checklist.md) to verify applicable behavior and report any checks you could not run.
