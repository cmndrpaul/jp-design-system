# JP Design System (JPDS) v1.0

**Flexible appearance. Consistent quality.**

## Philosophy and scope

Build modern, professional interfaces that make their intended tasks easy to understand and complete. Prioritize usability, accessibility, performance, consistency, maintainability, and responsiveness. Choose layouts, colors, and navigation for each project's purpose, industry, audience, brand, platform, and requirements.

Establish a clear hierarchy with consistent alignment, component proportions, and intentional whitespace. Keep the palette restrained and prefer subtle borders to heavy shadows. Give each visual element a purpose. Keep data-heavy interfaces compact and public-facing layouts spacious where the content benefits. Group related information directly in the layout and reserve cards for content that needs a distinct container.

## Color

Honor user preferences and existing brand colors. When colors are unspecified, propose a palette before implementation. Any color family is suitable when it supports the product's identity and usability. Reuse a prior project's palette only when intentionally requested.

Define neutral roles, content and surfaces, borders, action and interaction states, focus, disabled states, and semantic feedback. Build both light and dark tokens when required. Check actual foreground/background pairs in every supported theme and state. Add text, icons with accessible meaning, or another perceivable cue wherever color communicates status.

See [colors.md](colors.md) for role mapping, contrast checks, and an optional example palette.

## Typography

Respect brand typography and user preferences. When typography is unspecified, propose fonts based on purpose, audience, industry, readability, character shapes, and visual compatibility. Consider sans-serif, serif, monospace, display, handwritten, variable, and custom faces. Use one or two families where practical, and add others when their roles justify them. Give heading, body, display, and technical text distinct roles and use complementary pairings. Reuse prior project choices only with a design reason.

Build a project-specific scale with consistent size, weight, line height, and tracking for page titles, section headings, component headings, body, labels, captions, and supporting text. Adapt roles to viewport and product density. Use fluid sizing when appropriate. See [typography.md](typography.md) for the CSS role map and optional examples.

Keep text comfortable to read at supported widths and zoom levels. Allow text to wrap or reflow, including translated content. Avoid excessive uppercase, weight, tracking, oversized headings, and decorative faces in reading-heavy areas. Use tabular figures for aligned financial values, dates, statistics, and numerical tables where appropriate.

Use appropriately licensed fonts with coverage for required languages and characters. Load only needed families, weights, and subsets. Prefer WOFF2 for web delivery and consider variable fonts when they reduce overhead. Provide compatible fallbacks and minimize layout shifts during loading. Consider self-hosting for performance, reliability, and privacy, and avoid unnecessary external font requests.

## Spacing and responsive layout

Choose a spacing scale for the project's content density and platform. Define gutters, border widths, radii, shadows, control and icon sizes, focus geometry, and touch targets during planning. Keep page gutters consistent within each layout and align related elements on shared edges. Adjust density and navigation at widths where the content needs it. Support mobile, tablet, laptop, and desktop. Provide larger touch targets for touch and coarse pointers. Keep essential information available in tables and complex layouts, avoid overlap and page-level horizontal overflow, and test real viewport sizes, zoom, and input methods.

## Token architecture

- **Primitive values** define scales for spacing, sizing, borders, radii, and motion. Keep raw project palette values in the theme definition.
- **Semantic roles** express intended usage, such as text, background, focus, feedback, body typography, page gutter, and touch target. Map these roles for each supported theme.
- **Component aliases** map component-specific decisions to semantic roles. For instance, the primary action background uses the primary color role and its label uses the matching on-color role. Define these aliases where the component owns the styling.

Use [tokens.css](tokens.css) as the web contract for token names and roles. The project stylesheet supplies appearance values. Establish these values during design planning, before component implementation. Define shared values on the application theme root, and map theme-dependent roles on each supported light or dark root. On native platforms, use the same roles with the platform's theme APIs.

Before shipping, confirm every consumed role is defined in each supported theme, including responsive variants and overlay roots. Resolve aliases and verify the resulting value against the consuming CSS property's grammar. Check the applied styles in the browser, since a custom property can hold text that is invalid for the property using it. Verify the reduced-motion behavior in [motion.md](motion.md). Choose breakpoints based on content and use the project's responsive mechanisms.

## Accessibility and performance

Use semantic HTML on the web and native semantics elsewhere. Ensure logical keyboard navigation, visible focus, associated labels and errors, and accessible names for icon-only controls. Support platform accessibility preferences, including reduced motion, and verify contrast and non-color cues across supported themes.

Optimize images, fonts, and other assets. Limit dependencies, unnecessary renders and requests, and sequential request waterfalls. Use caching and prefetching where they help, and defer heavy resources until needed. Acknowledge interactions immediately and preserve user input and interface state when appropriate. See [components.md](components.md) for asynchronous feedback.

## Implementation workflow

1. Understand users, goals, required screens, features, and workflows.
2. Inspect established components, patterns, stack, and constraints.
3. Select the visual direction and propose unspecified color and typography choices.
4. Assign project token values for each supported theme and plan reusable components and responsive behavior.
5. Implement with consistent names and readable code. Centralize styling and separate business logic from presentation where appropriate. Preserve existing functionality and keep unrelated features out of scope.
6. Verify functionality, accessibility, responsiveness, and performance. Review consistency and remove unnecessary elements using [anti-slop.md](anti-slop.md) and [checklist.md](checklist.md).

Use JPDS as the standing design standard unless explicit project requirements call for a different approach. Prioritize functional, reliable interfaces over visual trends.
