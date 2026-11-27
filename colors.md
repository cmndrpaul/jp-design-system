# Project color

During planning, use the project's brand, audience, purpose, industry, and user preferences to choose a palette. Propose a direction before implementation when colors are unspecified. Any color family can work when contrast, meaning, and visual coherence hold.

## Map and verify roles

Define the applicable `--jpds-color-*` roles from [tokens.css](tokens.css) as CSS colors within each supported theme. Put light and dark mappings on their respective theme roots and explicitly alias values that should match. Use background, surface, and elevated surface for layers. Use border for subtle separators and control-border wherever a boundary identifies an interactive control.

Pair each action with its on-color role and check the pair across default, hover, and active states. Verify focus against adjacent surfaces. Use status text on its matching status surface, with a label or other perceivable cue. Treat status marker colors as separate from status text. Verify text, controls, and indicators in their rendered context, including any transparency.

## Optional reference palette

Each suffix below follows `--jpds-color-`. These values illustrate one direction. Choose and validate each project's palette independently. For example, the light secondary text needs a pairing check against the chosen surface before use.

| Role suffix | Light example | Dark example |
| --- | --- | --- |
| `background` | `#F8FAFC` | `#020617` |
| `surface` | `#FFFFFF` | `#0F172A` |
| `surface-elevated` | `#FFFFFF` | `#1E293B` |
| `text` | `#0F172A` | `#F8FAFC` |
| `text-secondary` | `#64748B` | `#94A3B8` |
| `text-muted` | `#475569` | `#94A3B8` |
| `border` | `#E2E8F0` | `#334155` |
| `control-border` | `#64748B` | `#94A3B8` |
| `primary` | `#0F172A` | `#E2E8F0` |
| `primary-hover` | `#1E293B` | `#F1F5F9` |
| `primary-active` | `#334155` | `#FFFFFF` |
| `on-primary` | `#FFFFFF` | `#0F172A` |
| `secondary` | `#334155` | `#334155` |
| `secondary-hover` | `#475569` | `#475569` |
| `secondary-active` | `#1E293B` | `#3D4C60` |
| `on-secondary` | `#FFFFFF` | `#F8FAFC` |
| `accent` | `#2563EB` | `#60A5FA` |
| `accent-hover` | `#1D4ED8` | `#93C5FD` |
| `accent-active` | `#1E40AF` | `#BFDBFE` |
| `on-accent` | `#FFFFFF` | `#020617` |
| `focus` | `#2563EB` | `#93C5FD` |
| `selected-surface` | `#DBEAFE` | `#1E3A5F` |
| `selected-text` | `#1E3A8A` | `#DBEAFE` |
| `disabled-surface` | `#E2E8F0` | `#1E293B` |
| `disabled-text` | `#475569` | `#94A3B8` |
| `success` | `#16A34A` | `#4ADE80` |
| `success-surface` | `#F0FDF4` | `#052E16` |
| `success-text` | `#166534` | `#86EFAC` |
| `warning` | `#D97706` | `#FBBF24` |
| `warning-surface` | `#FFF7ED` | `#431407` |
| `warning-text` | `#9A3412` | `#FDE68A` |
| `error` | `#DC2626` | `#F87171` |
| `error-surface` | `#FEF2F2` | `#450A0A` |
| `error-text` | `#991B1B` | `#FECACA` |
| `info` | `#2563EB` | `#60A5FA` |
| `info-surface` | `#EFF6FF` | `#172554` |
| `info-text` | `#1E40AF` | `#BFDBFE` |
| `destructive` | `#B91C1C` | `#F87171` |
| `destructive-hover` | `#991B1B` | `#FCA5A5` |
| `destructive-active` | `#7F1D1D` | `#FECACA` |
| `on-destructive` | `#FFFFFF` | `#450A0A` |
