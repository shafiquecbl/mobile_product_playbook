# Surface treatments, interaction and motion

Initial source review · 3 December 2026. These are decisions to investigate and a proposed comparison for the mobile design program. Device trials are pending.

## What makes two designs look different?

A card groups content about an item. An outline draws a boundary. A single card can have both. Flutter exposes elevated, filled and outlined Material cards, which gives us three real specimens sharing the same content structure. A single app can also use grouped rows for settings, cards for browsing and a sheet for an action. [Flutter Card API and visual samples](https://api.flutter.dev/flutter/material/Card-class.html) · [Material guidance on card content and actions](https://m1.material.io/components/cards.html)

| Decision | Alternatives worth comparing | What to inspect on the phone |
| --- | --- | --- |
| How people use the collection | Grouped rows for scanning comparable records, cards for mixed media and distinct actions, an editorial composition for reading | Can someone find a named item and identify its action with realistic content? |
| How a group is distinguished | Space, inset divider, tonal fill, outline, elevation | Put the group beside another at actual size. Look for lost edges, doubled separators and shadows that make ordinary items appear raised. |
| How personality appears in individual controls | Typeface and optical weight, corner profile, internal spacing, border weight, icon drawing, a single accent or an image asset | Hold layout and labels constant. Compare the same control at rest, pressed, selected and enlarged. Ask the reviewer which they would keep. |
| Where translucency fits | Solid surface or translucent navigation above scrolling content | Scroll text, a bright photo and a dark photo under it. Check readability, tap targets and an opaque fallback on the same backgrounds. Apple describes glass as a functional layer for controls and navigation. [Apple’s material demonstration](https://developer.apple.com/videos/play/wwdc2025/219/) |

The table is a proposed vocabulary. A later reference board should show examples on different products with comparable components. “iOS-like” can express responsive gestures, typography or depth. Record which examples the reviewer selected before deciding what goes into a theme.

## Which motion tells the user something?

| Moment | Candidate behavior to compare | What would make us change it? |
| --- | --- | --- |
| Press, select, drag or undo | Give feedback at touch-down where appropriate. Let a dragged surface track the finger. Allow reversal and interruption from its current position. | Repeated presses feel delayed, the visible control jumps on reversal, or a gesture loses the action. [Apple’s fluid interface demonstrations](https://developer.apple.com/videos/play/wwdc2018/803/) |
| Move between screens | Try an ordinary route transition, a shared element for the same object, a shared axis for ordered steps, or a brief fade-through for unrelated peers. | Back loses position or focus, movement suggests a relationship the content does not have, or a user has to wait to take the next action. [Flutter team’s Material motion examples](https://pub.dev/packages/animations) |
| Receive data or reveal text | Keep existing content readable during loading. Reveal a new result in one block or meaningful chunks. Keep the action and viewport steady when a longer line wraps. | Scrolling is pulled away from an earlier passage, a screen reader repeats partial words, or an artificial typing effect delays a ready answer. These are proposed checks. [Apple motion guidance](https://developer.apple.com/design/human-interface-guidelines/motion) |
| Show personality | Try a short occasional illustration response after a meaningful event. Compare its first use with its fifth repetition. | It competes with the primary action or the user must wait for the effect. Frequency is an explicit consideration in Kowalski’s examples. [Emil Kowalski on purposeful animation](https://emilkowal.ski/ui/you-dont-need-animations) |
| Keep context while scrolling | Try a pinned section heading for a long grouped list or a collapsing title where more reading space matters. Flutter slivers compose these regions in one scrolling view. | A sticky header covers the focused row, headings jump as text scales, or restoring a detail view loses the selected row. [Flutter sliver guide](https://docs.flutter.dev/ui/layout/scrolling/slivers) |

For the reduced-motion version, keep the same outcome and make progress or selection readable through text, color plus shape, or a static illustration. Flutter exposes the platform animation preference. Compare physical-device recordings for feel and use profile mode for UI and raster frame times at the device's actual refresh rate. [Flutter motion preference](https://api.flutter.dev/flutter/widgets/MediaQuery/disableAnimationsOf.html) · [Flutter DevTools performance](https://docs.flutter.dev/tools/devtools/performance) · [W3C explanation of interaction-triggered motion, Level AAA for web](https://www.w3.org/WAI/WCAG22/Understanding/animation-from-interactions.html)

## One trial for the next discussion

Use a fictional library with the same titles, icons, type scale and reading task. First show filled and outlined versions of the same saved-item card at phone size. Keep the winner and compare it with a grouped-row arrangement. Record the visual preference and separately check whether each option is easy to scan with a long title. This isolates treatment from the decision to use a card.

Then open one saved item, expand a passage, swipe back halfway, complete the return and open it again. Capture the first, intermediate and final frames and the restored scroll position. Repeat with reduced motion and large text. Record whether the reader could continue immediately, which gestures felt responsive, and any visible jump. A technique earns a place in a skill after it survives this test on another product brief.

## Current coverage and open questions

The existing behavior skill already covers repeated transitions, canceled gestures and in-place changes. The visual skill already asks for matched component comparisons. Reuse both when developing the Flutter examples. The open questions are which treatments the reviewer prefers on different product briefs, which transitions survive repeated use and which examples perform well on the lower-end devices that each brief supports. [Existing gesture checks](../../../.agents/skills/mobile-ux-behavior/references/gesture-and-motion.md) · [Existing component comparison](../../../.agents/skills/mobile-visual-accessibility/references/component-craft.md)

Discovery routes included platform design guidance on adaptive materials and gestures, the component developer’s API for real visual variants, motion examples maintained by Flutter, a practitioner’s test for repeated animations and accessibility guidance. The Material 3 card site uses a JavaScript shell. The official Flutter samples supplied inspectable variant definitions and the earlier Material guidance supplied grouping examples. A later pass should compare live mobile references and recordings against the proposed distinctions.

The [motion research and interactive lab](motion/README.md) extends these comparisons to gesture velocity and interruption, optimistic recovery, viewport anchoring, streamed text, predictive back, haptics and frame pacing.
