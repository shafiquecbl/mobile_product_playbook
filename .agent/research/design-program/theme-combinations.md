# How to build a theme from component decisions

Research and teaching study, 7 December 2026. The examples below illustrate decisions for a mobile product. The preset names are descriptive working names. The interactive Work queue is a teaching sample.

## Questions investigated

The search started with grouping and component variants, then used independent queries about type, platform materials, theme APIs and accessibility. Each question below can also be used to study an unfamiliar reference.

| Search question | Finding from original guidance | Decision to try |
| --- | --- | --- |
| When should content be a card, a divided list or a table? | [USWDS cards](https://designsystem.digital.gov/components/card/) describe independently meaningful items. [GOV.UK summary lists](https://design-system.service.gov.uk/components/summary-list/) show row rules, optional border removal and summary cards with record-level actions. | Give a project with its own actions a perimeter. Put a directory of comparable names on a shared surface. Test whether a reader can associate each action with its owner. |
| Do all controls in one theme need the same border or fill? | [Radix theme overview](https://www.radix-ui.com/themes/docs/theme/overview) distinguishes theme settings from variants that communicate relative importance. Its [card examples](https://www.radix-ui.com/themes/docs/components/card) show multiple treatments for one component. | An outlined record can contain a tonal filter and a solid primary action. Assign the same treatment to the same role elsewhere. |
| How should selection, focus and boundaries coexist? | [Carbon structured list](https://carbondesignsystem.com/components/structured-list/style/) maps dividers, selected rows and focus separately. [WAI keyboard guidance](https://www.w3.org/WAI/ARIA/apg/practices/keyboard-interface/) distinguishes selection from keyboard focus. | Leave a selected filter checked while focus moves to another control. A decorative card border, a selected mark and a focus ring have different jobs. |
| Where does depth or translucency earn its place? | [Atlassian elevation](https://atlassian.design/foundations/elevation/) distinguishes surfaces by level. [Fluent materials](https://fluent2.microsoft.design/material) gives surfaces different material roles. [Apple materials](https://developer.apple.com/design/human-interface-guidelines/materials) uses Liquid Glass for navigation and controls over content and addresses transparency preferences. | Open a menu across two differently coloured regions. Separate that panel with an edge or shadow. Try glass on navigation over photography with a solid fallback. |
| Can two screens share a brand while using different typography? | [Carbon type strategies](https://www.carbondesignsystem.com/building-blocks/foundations/typography/style-strategies) discusses productive, expressive and blended moments. | Give a story or milestone an expressive headline. Keep form labels, numeric columns and row actions readable at the working density. |
| Which decisions travel across light and dark modes? | [Carbon colour usage](https://carbondesignsystem.com/elements/color/usage/) uses roles for page and layers. [Spectrum theme API](https://opensource.adobe.com/spectrum-web-components/tools/theme/api/) shows how named tokens can retain their role as values change. | Compare adjacent surfaces, text, inactive controls, selected items and focus in each mode. Set dark values for the same relationship. A literal colour inversion is only one possible rendering. |
| When does an option deserve a preset? | Radix and Spectrum demonstrate independently configurable theme settings and component variants. The naming threshold is a product decision. | Offer a variant when the decision belongs to one control family. Name a preset when a repeatable set of defaults changes the experience across several important screens and is useful to select together. |

## Designing a combination

1. Pick a real task and identify what users compare, what they act on and what interrupts the task. A browse screen, a dense directory and a confirmation cover different demands.
2. Decide how users see groups at rest. Try spacing first, then a divider, a surface-tone change or a perimeter. Check nested content. A ring of borders around every item can conceal which group owns an action.
3. Assign emphasis to controls. Write down the default for the primary action, secondary action, inactive filter, selected filter, focused field and overlay. For each, name the visual cue and its purpose.
4. Choose typography, density, radius, accent and imagery for the content. A bento grid governs arrangement. An editorial headline governs voice. A glass panel governs material. They can coexist because each answers a different question.
5. Hold content and layout constant for the first comparison. Change one family to learn its contribution, then assemble a complete candidate. Where a design depends on large photography or rearranged content, test that separately as a composition.
6. Compare the proposal on Work, People Search and a confirmation in light and dark. Try selection, keyboard focus, long labels and an open overlay. Record where the rule breaks and whether the exception follows a meaningful role.

## Candidate directions

| Direction | How content is grouped | Where emphasis goes | Useful test |
| --- | --- | --- | --- |
| Soft Surface | White cards on a quiet grey canvas | Filled action, active pill | Can a secondary control sit inside the white card without disappearing? |
| Tonal | Neutral or tinted cards on a lighter canvas | Ink and a reserved accent | Do nested controls retain their boundaries? |
| Outlined with tonal controls | Independent records have a thin stroke; collections can share one | Soft idle filters, checked selection, solid primary | Can you still see selection and keyboard focus separately? |
| Flat list | Headings, alignment and row dividers | Current row or action | Can you connect an overflow action to the correct row? |
| Editorial | Space, type scale and a small number of rules | Title, image or lead story | Does a long heading wrap while the underlying controls remain usable? |
| Media-led with overlay controls | Full-bleed image or video, legible scrim | Playback or navigation layer | Try a bright frame, a dark frame and reduced transparency. Assets and composition are needed in addition to theme tokens. |

The first five directions appear in the comparison. The media-led direction needs actual media to judge. These are options for exploration, not six promised package presets.
