# JPDS release checklist

Mark checks as complete after verification. Record checks that do not apply and report unverified behavior with the reason.

## Function and feedback

- [ ] Buttons, icon controls, links, and navigation work through normal entry points.
- [ ] Interactive controls provide immediate feedback and expose all applicable states.
- [ ] Forms show usable labels, validation, errors, and recovery. Failed submissions preserve input where appropriate, and repeat submissions are guarded.
- [ ] Loading, background refresh, empty, success, error, and retry states work where applicable. Success reflects the actual outcome.
- [ ] Existing functionality remains intact. All visible functionality and displayed metrics are genuine.

## Layout and visual consistency

- [ ] Project appearance values were chosen during planning. Pages use consistent tokens, hierarchy, spacing, and component patterns.
- [ ] Each consumed token resolves to a value valid for its CSS property in every supported theme and responsive variant. Check actual applied styles, including overlays and component states.
- [ ] Actual mobile, tablet, laptop, and desktop viewport sizes work without overlap, clipping, or page-level horizontal overflow.
- [ ] Navigation adapts across viewports, touch targets are usable, and essential data and actions remain available.
- [ ] Supported light and dark themes are consistent. Verify contrast across relevant states and surface pairings.
- [ ] Layout stays stable during loading and navigation. Unnecessary visual effects and decorative elements are removed.

## Accessibility

- [ ] Keyboard navigation, visible focus, focus return, labels, and accessible names work.
- [ ] Status and errors are understandable without color alone and announced where appropriate.
- [ ] Content remains readable and usable with zoom, text expansion, and supported languages.
- [ ] Reduced-motion preferences are honored and feedback remains perceivable.

## Performance and delivery

- [ ] Assets and font loads are optimized. Check for unnecessary requests, dependency overhead, avoidable renders, and loading delays.
- [ ] Existing build, lint, and relevant tests pass where available.
- [ ] Applicable workflows were exercised in context. The delivery summary records any unverified behavior.
