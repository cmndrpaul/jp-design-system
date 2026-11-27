# Component standards

Use existing native controls and established project components where they support the workflow. Give related controls consistent proportions, icon sizes, alignment, and spacing. Choose control dimensions, radii, border weights, and elevation for the project's density, brand, and platform. Set them in the project theme using [tokens.css](tokens.css). Increase hit areas on touch devices. Keep shadows subtle and use them primarily where elevation clarifies a relationship.

## Interaction states

Define every applicable state and verify combinations such as focused and invalid, selected and hovered, or focused during submission.

| State | Expected behavior |
| --- | --- |
| Default | Show the control's purpose, current value, and available action. |
| Hover | Indicate interactivity for hover-capable pointers. |
| Active | Acknowledge a press immediately and distinguish it from a persistent selection. |
| Focus | Show a visible indicator and keep it clear of clipping or overlays. |
| Disabled | Convey unavailability semantically and visually. Explain the reason when users need it to proceed. |
| Loading | Keep the label or accessible name meaningful and prevent repeat activation. Announce progress when meaningful. |
| Success | Confirm the actual result and preserve context. |
| Error | Explain the problem and the recovery action. Associate field errors with their controls. |

## Controls and overlays

| Component | Standard |
| --- | --- |
| Buttons | Use primary actions for the main task, secondary actions for supporting tasks, and a distinct destructive treatment for destructive actions. Give each button a working action. Give icon-only controls accessible names and use tooltips when the meaning needs clarification. Use links for navigation. |
| Inputs | Use persistent labels, appropriate input types, and associated descriptions and errors. Preserve entered values after recoverable failures. |
| Dropdowns | Use native selects for simple choices where suitable. Keep selection and menu actions distinct. For custom controls, provide matching keyboard behavior, clear selected states, dismissal, and focus return as appropriate. |
| Checkboxes and radio buttons | Use checkboxes for independent or multiple selections and radios for one choice in a group. Label each choice and provide a group label where needed. |
| Switches | Use for on/off settings with clear state and a stable accessible name. Communicate whether changes apply immediately. |
| Tables | Use clear headers, consistent alignment, and accessible row actions. Align comparable numerical values and use tabular figures where helpful. |
| Modals | Use for tasks that require focused attention. Provide a title, appropriate initial focus, keyboard containment, a clear close action, and focus return on dismissal. |
| Tooltips | Keep them brief and supplementary. Make them available on keyboard focus and pointer hover where appropriate. Keep essential information available through the control or visible copy. |
| Tabs | Use for related panels in a shared context. Expose the selected tab and corresponding panel, and support the expected keyboard interactions. |
| Navigation | Mark the current location visibly and programmatically. Keep placement consistent and preserve useful state. |
| Notifications | Use contextual feedback for field and task issues. Announce updates according to urgency and keep critical instructions available long enough to act. |
| Pagination | Label controls clearly, expose the current page, and keep search, filters, and sorting consistent as users page through results. |

## Navigation and data

Use sidebars where complex dashboards and management systems benefit from persistent navigation. Use top navigation for simple site structures and platform-appropriate patterns on mobile. Limit nesting and use breadcrumbs where they clarify location. Keep navigation stable during route changes.

Keep data tables compact and readable. Provide search, sorting, filtering, and pagination where the data warrants them. Keep row actions reachable by keyboard and touch. At narrow widths, prioritize essential columns and make remaining data available through details or a clearly usable scroll region. Use relevant metrics and charts that answer real questions. Explain empty results and give a next action where appropriate, such as clearing filters.

## Asynchronous feedback

Give every asynchronous action timely feedback. For form submissions, indicate loading at the action and guard the operation against duplicate submissions. Use skeletons when their structure improves orientation, reserve space to prevent shifts, and keep existing content visible during background refreshes when possible. Scope blocking loading to the affected region or workflow.

Show success after confirmation and explain failures in plain language. Preserve user input and context and offer retry for recoverable failures where appropriate. Avoid artificial delays. See [motion.md](motion.md) for motion behavior and [checklist.md](checklist.md) for verification.
