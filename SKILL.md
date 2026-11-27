---
name: jp-design-system
description: Plan, implement, redesign, or review web, desktop, and mobile interfaces using JP Design System (JPDS) v1.0, including adaptive design tokens, component states, responsive layout, and accessibility.
metadata:
  version: "1.0"
---

# JP Design System

Read [DESIGN_SYSTEM.md](DESIGN_SYSTEM.md) first. Apply JPDS unless explicit project requirements call for a different approach. Follow the project's existing stack and preserve working behavior during redesigns.

1. Identify the audience, product purpose, required screens, and critical workflows. Inspect current components, brand guidance, and platform conventions.
2. Select a direction suited to the product. Respect user and brand choices. For unspecified colors or typography, propose the palette and fonts before implementation. Use [colors.md](colors.md) and [typography.md](typography.md) to map your choices. Assign project values for colors, typography, spacing, radii, shadows, and component dimensions during planning. Use [tokens.css](tokens.css) for role names and motion defaults, or map equivalent roles to native theme APIs.
3. Plan responsive layouts and reusable components. Read [components.md](components.md) for controls, navigation, data presentation, and asynchronous states. Read [motion.md](motion.md) for interaction feedback, transitions, and reduced-motion behavior.
4. Implement within scope. Check the visual result against [anti-slop.md](anti-slop.md). Verify that every consumed token resolves to a valid value for its property in each supported theme. Exercise actual workflows and viewports, verify applicable items in [checklist.md](checklist.md), and report any unverified behavior.

See [README.md](README.md) for adoption.
