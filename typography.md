# Project typography

During planning, choose fonts, roles, and a scale based on brand, audience, language coverage, content density, and platform. Propose choices before implementation when unspecified. Consider any suitable font category. Prefer one or two complementary families where practical and add others when their roles justify them.

## Map and verify roles

Map heading, body, display, and technical type to the semantic roles in [tokens.css](tokens.css). Share a family across roles when appropriate. Use valid font stacks with fallbacks and a scale suited to the project. Test wrapping, zoom, language coverage, and hierarchy across target widths. Use licensed fonts and load only needed weights and character sets. Consider WOFF2, variable fonts, and self-hosting where they benefit the project. Check layout stability during font loading.

## Optional reference values

The following illustrate one web type system. Use values valid for the indicated CSS properties when defining project tokens.

| Token | CSS property | Example |
| --- | --- | --- |
| `--jpds-font-body` | `font-family` | `system-ui, sans-serif` |
| `--jpds-font-heading` | `font-family` | `var(--jpds-font-body)` |
| `--jpds-font-display` | `font-family` | `var(--jpds-font-heading)` |
| `--jpds-font-mono` | `font-family` | `ui-monospace, monospace` |
| `--jpds-font-size-page` | `font-size` | `clamp(1.5rem, 1.25rem + 1vw, 2rem)` |
| `--jpds-font-size-section` | `font-size` | `clamp(1.125rem, 1rem + 0.5vw, 1.25rem)` |
| `--jpds-font-size-component` | `font-size` | `clamp(0.875rem, 0.8125rem + 0.25vw, 1rem)` |
| `--jpds-font-size-body` | `font-size` | `0.875rem` |
| `--jpds-font-size-label` | `font-size` | `var(--jpds-font-size-body)` |
| `--jpds-font-size-supporting` | `font-size` | `0.8125rem` |
| `--jpds-font-size-caption` | `font-size` | `0.75rem` |
| `--jpds-font-weight-regular` | `font-weight` | `400` |
| `--jpds-font-weight-medium` | `font-weight` | `500` |
| `--jpds-font-weight-semibold` | `font-weight` | `600` |
| `--jpds-line-height-heading` | `line-height` | `1.25` |
| `--jpds-line-height-body` | `line-height` | `1.5` |
| `--jpds-line-height-supporting` | `line-height` | `1.4` |
| `--jpds-tracking-body` | `letter-spacing` | `normal` |
| `--jpds-tracking-heading` | `letter-spacing` | `normal` |
| `--jpds-numeric-variant` | `font-variant-numeric` | `tabular-nums` |
