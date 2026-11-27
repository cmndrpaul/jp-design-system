# Motion and micro-interactions

Use motion to acknowledge input, clarify state changes, or show the relationship between elements. Normal transitions generally take 150–250ms. Use the fast, standard, and slow duration roles in [tokens.css](tokens.css) or map equivalent native values. Prefer opacity and transforms where they serve the interaction. Transition specific properties and avoid movement that causes content to jump.

| Interaction | Guidance |
| --- | --- |
| Buttons | Give immediate hover, press, and focus feedback. |
| Navigation and tabs | Update the active state immediately. Keep the layout stable while the content changes. |
| Dropdowns and modals | Use a brief fade or small transform if it clarifies entry or exit. Coordinate focus and dismissal with the actual interactive state. |
| Sidebars and expandable sections | Clarify the direction of expansion. Keep controls and content reachable as the state changes. |
| Theme switching | Keep a theme transition brief if used. Ensure focus, feedback, and text remain perceptible throughout. |
| Notifications | Use a restrained reveal and let urgency and readability govern dismissal. |

Avoid decorative bouncing, glowing, floating, parallax, and continuous animation. Start navigation, submissions, and other important actions immediately. Keep functionality independent of animation completion, including callbacks that may be skipped when duration is zero.

To tune the CSS defaults, set `--jpds-project-motion-fast`, `--jpds-project-motion-standard`, `--jpds-project-motion-slow`, or `--jpds-project-motion-easing` on the same theme root. Use nonnegative durations and a valid CSS easing. Consume the effective `--jpds-motion-*` roles so the reduced-motion override stays in effect.

Honor platform reduced-motion settings. On the web, `tokens.css` sets the duration tokens to zero under `prefers-reduced-motion: reduce`. Apply the preference to any animations managed outside those tokens, including scripts. Preserve feedback through text, state, or static styling. Verify both preference settings and rapid repeated interaction.
