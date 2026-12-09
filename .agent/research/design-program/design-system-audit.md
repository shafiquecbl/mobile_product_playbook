# From the Material theme to a mobile design system

4 December 2026. The owner approved the global corner-radius preview. This study maps existing decisions and identifies the next visual review.

## What a team should be able to answer

A designer starting a new screen should know what the user needs to see first, what deserves emphasis, which controls to combine and how the screen responds to action or failure. A developer should be able to reproduce those choices using the package. A reviewer should know what to check when content, language, brightness or text size changes.

A foundation supplies reusable decisions about color, type, space, shape or motion. A token gives one of those decisions a stable name. A component applies several decisions to one control. A pattern explains how several controls work together to complete a task. Guidelines and a change process make these decisions usable across teams. A visual style can have multiple themes, and a bento grid describes a composition.

## Audit against the current code

| Area | Evidence today | Decision or evidence still needed |
|---|---|---|
| Color and surfaces | Preset light/dark schemes, seed and complete-scheme overrides, semantic feedback and media roles. The original Card uses a filled surface at zero elevation. | Show which surface/foreground pairs to use for page, card, action, selection, metadata and feedback. Establish when focus, border or elevation supplies separation. |
| Typography | Poppins family, Display through Label roles, weights, leading, tracking, overrides and selected 2× scaling tests. | Map a screen title, section, row, helper, number and action to roles. Demonstrate wrapping, long labels, font fallback and RTL where relevant. |
| Spacing, shape and layout | Page, menu and field insets, section and content gaps, two densities and approved radius options. | Define how edges line up, how related items are grouped and when width calls for a second pane or a maximum reading width. |
| Components and interaction | 131 gallery widget types across 39 reviewed groups. Selected states, clearable search, dialogs, menus and press/focus examples. | Document choice by intent, including filled versus tonal actions, when inline feedback suffices and when a decision warrants a dialog. |
| Patterns and content | The gallery and Math Solver case contain real examples. | Turn common tasks into reusable guidance for query → results → no match, save → feedback, destructive actions and recovery. Include action wording, retry and focus behavior. |
| Icons, media and data | The package styles icons and badges and exposes foregrounds for use over media. The broader playbook records reference and asset choices. | Decide icon family, visual weight, selected-state pairing, when imagery helps and how charts convey meaning without color alone. |
| Motion and accessibility | Press feedback, native transitions, targeted contrast/size tests and a separate motion lab. | Choose recurring motion behaviors and reduced-motion alternatives. Verify representative flows with focus order, screen reader, large text and contrasting states. Existing tests establish specific checks only. |
| Maintenance | Public settings, component overrides, gallery, test suite and review checklist. | Define which changes introduce a shared role, how a new pattern gains approval and where designers and developers find its current guidance. |

See [package guide](../../../packages/material_theme/README.md), [color scheme](../../../packages/material_theme/lib/src/foundations/color_scheme.dart), [type scale](../../../packages/material_theme/lib/src/foundations/typography.dart) and [gallery evidence](../../../examples/flutter_widget_gallery/README.md).

## How to make the first decisions

1. Start from the task and approved reference. On a save form the next action needs emphasis, selected options need recognition and errors need explanation.
2. Assign pairs of colors by purpose. In the approved preset, primary lime #CEF391 pairs with #142011 for text and icons. Their WCAG relative luminance contrast is 13.54:1. White on the same lime would be 1.25:1. Normal text generally needs 4.5:1. Validate actually rendered pairs in each brightness and state, including any overlay or transparency.
3. Assign whole type roles. The existing titleLarge uses 22 logical pixels at default scale, weight 500 and height 1.24. bodyLarge and labelLarge both use size 16 but have different leading and jobs. Review roles together with real content at normal and large text.
4. Review the same composed screen in light and dark. First show the approved baseline with its role labels outside the UI. Then compare one alternative at a time. Where an existing role works, record how to use it.
5. Initial preview brief: a populated Flashcards setup with a title, description, selected count, text field, Generate action and optional secondary action. Include field-error and large-text frames. Leave palette, content and viewport constant when comparing two typography hierarchies. Record only the decisions the owner approves.

## Follow-up review

The [visual review](system-review/index.html) and [evaluation record](system-review/review.md) exercise these decisions on two familiar flows and one unfamiliar brief. The [operator guide](system-review/usage-guide.md) is the standalone handoff used in the independent trial.

## Research sources

Atlassian catalogs foundations and explains semantic naming. Flutter describes paired Material color roles. Carbon defines type styles as combinations of metrics with task-dependent use. GOV.UK demonstrates how patterns combine components around user tasks. W3C supplies the contrast measurement and thresholds. The Design Tokens Community Group defines a token interchange format, an option if the same decisions later need to travel between tools.

[Atlassian foundations](https://atlassian.design/foundations/tokens/) · [Material color roles](https://api.flutter.dev/flutter/material/ColorScheme-class.html) · [Carbon typography](https://www.carbondesignsystem.com/building-blocks/foundations/typography/overview) · [GOV.UK patterns](https://design-system.service.gov.uk/patterns/) · [WCAG contrast](https://www.w3.org/WAI/WCAG22/Understanding/contrast-minimum.html) · [Design Tokens Format](https://www.designtokens.org/tr/2025.10/format/)
