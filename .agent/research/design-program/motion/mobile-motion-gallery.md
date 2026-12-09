# Mobile motion review checklist

5 December 2026. Review order for the [Motion Examples](https://motion.dev/examples) and our [motion research](motion-repertoire.md). The owner chose one combined review of all twelve groups. The Flutter gallery keeps these experiments separate from the published theme. Similar React, Vue and JavaScript implementations are grouped by the job a mobile user is doing. Each live URL comes from its example page. Links and access labels were checked. Phone gesture quality and Flutter performance remain untested.

| Group | Direct demo | Try | Potential app use or review question |
|---|---|---|---|
| 1. Tap, hold and repeat | [Live demo](https://examples.motion.dev/react/press-hold) · [Source page](https://motion.dev/examples/react-press-hold) | Release early, then hold until the lock opens. | A hold should acknowledge touch immediately and show when the action commits. |
| 2. Selection and toggles | [Live demo](https://examples.motion.dev/react/layout-animation) · [Source page](https://motion.dev/examples/react-layout-animation) | Tap the switch, then tap again while the thumb is moving. | Change a preference on the latest input and redirect the thumb from its current position. |
| 3. Menus and staged content reveal | [Live demo](https://examples.motion.dev/react/variants) · [Source page](https://motion.dev/examples/react-variants) | Open the menu and close it before all the entries arrive. | Let a learner reach a destination while the surrounding entries settle. |
| 4. Screen transitions and interactive back | [Live demo](https://examples.motion.dev/react/animate-view-app-store) · [Source page](https://motion.dev/examples/react-animate-view-app-store) | Open a card and close it. Follow the image and title in both directions. | Keep the selected item identifiable on the detail screen and on return. |
| 5. List insertion, removal and reorder | [Live demo](https://examples.motion.dev/react/reorder-grid) · [Source page](https://motion.dev/examples/react-reorder-grid) | Drag a tile across its neighbours, then move it back. | In a study queue, the surrounding items should make room and the dragged item should retain its identity. |
| 6. Scrolling and adaptive layout | [Live demo](https://examples.motion.dev/react/scroll-hide-header) · [Source page](https://motion.dev/examples/react-scroll-hide-header) | Scroll down and reverse direction halfway through the header motion. | A long reading screen can recover its navigation as soon as the reader scrolls back. |
| 7. Sheets, keyboard and dismissal | [Live demo](https://examples.motion.dev/react/sheet-modal?gate=compact) · Motion+ · [Source page](https://motion.dev/examples/react-sheet-modal) | Drag the sheet partway, release, then compare with a fast swipe. | Dragging should remain under the finger. The release decides where the sheet settles. |
| 8. Loading, results and recovery | [Live demo](https://examples.motion.dev/react/animate-suspense-wait?gate=compact) · Motion+ · [Source page](https://motion.dev/examples/react-animate-suspense-wait) | Replay the loading-to-content change. Watch the moment at which the spinner leaves. | Keep the action understandable while waiting. Also review fast completion, failure and retry in a later product trial. |
| 9. Notifications and feedback | [Live demo](https://examples.motion.dev/react/toast-stack?gate=compact) · Motion+ · [Source page](https://motion.dev/examples/react-toast-stack) | Trigger several notices and watch how earlier ones move in the stack. | A fresh notice should leave the current task usable. Compare dismissal with a second arrival. |
| 10. Changing text and values | [Live demo](https://examples.motion.dev/react/typewriter-change-content?gate=compact) · Motion+ · [Source page](https://motion.dev/examples/react-typewriter-change-content) | Change the text and observe how the display moves between messages. | For a tutor reply, test reading position, interruption and reduced motion separately from the type effect. |
| 11. Direct manipulation of media and maps | [Live demo](https://examples.motion.dev/react/pinch-zoom) · [Source page](https://motion.dev/examples/react-pinch-zoom) | On a phone, pinch a photo around a specific detail. | For a worksheet scan, the detail between the fingers should remain easy to follow. |
| 12. Expressive and ambient motion | [Live demo](https://examples.motion.dev/react/tap-double) · [Source page](https://motion.dev/examples/react-tap-double) | Double-tap different places on the image. | A brief response at the touch point can confirm a favourite while the persistent selected state remains visible. |

For accessible alternatives to the membership examples, use [Vaul snap points](https://docs.vaul.emilkowal.ski/snap-points) for dragging, [Sonner](https://sonner.emilkowal.ski/) for Promise and notification feedback, and the [existing Reading Room](index.html) for progressive text. These are separate examples.

### What else to try in these groups

- **2–3 · Selection and reveal.** Compare a sliding tab indicator with a switch. Open and reverse a staggered reveal. Check when the first action becomes usable.
- **4–6 · Navigation, lists and scroll.** Track the title, image and selection together on forward and back. Cancel back mid-gesture. Insert or remove a row while reading farther down the list. Recheck scroll position when the viewport changes width. [Cover archive](navigation/index.html) · [Harbor log](advanced/index.html)
- **7–9 · System surfaces and asynchronous feedback.** Hand a drag from the sheet to its inner list. Open the keyboard with the composer focused. Compare fast success, delayed content, failed media, retry and undo. Reserve room for a late image so the reading position stays stable. [Harbor log](advanced/index.html) · [Transfer demo](transfer/index.html)
- **10–12 · Live data, touch and expression.** Compare streaming text with a number or chart receiving a new target mid-animation. Interrupt a map camera move with a pan. Compare a short acknowledgement with a continuous ambient effect that changes intensity, pauses and resumes. [Reading Room](index.html) · [Harbor chart](advanced/index.html) · [Wind controls](wind/index.html)

Across groups, review interruption, repeated input, reduced motion and a visible equivalent for any sound or haptic cue. For a later device trial, check focus and state after backgrounding or rotation, and frame pacing on a lower-powered handset. A browser demo is evidence of an interaction idea. Native gesture behavior and rendering cost need device evidence.

## Group 1 review · Tap, hold and repeat

| Gesture | Live comparison | Proposed app behavior |
|---|---|---|
| Ordinary tap | [Press](https://examples.motion.dev/js/press). Press down slowly, release inside, then try dragging outside before release. | On a Save button, acknowledge contact immediately. A release inside triggers Save once. Dragging away cancels the press. Show “Saved” only when saving succeeds. |
| Deliberate hold | [Hold to unlock](https://examples.motion.dev/react/press-hold). Release partway, then try a full hold. | For an explicitly labelled hold action, show progress under the finger. Early release clears progress. Completion has one visible confirmation. Provide an accessible activation path. |
| Hold to repeat | [Repeating stepper](https://examples.motion.dev/react/press-repeat). Tap plus once, then hold and release. | For a quantity control, a tap adds one. A hold repeats within the allowed range and stops immediately on release or cancellation. |

**First design decision.** For ordinary actions, compare the existing Material pressed treatment with subtle press compression on the same FilledButton. Keep its touch target and surrounding layout fixed. Try the same behavior on a filled icon button before choosing whether it is worth sharing. Rapid taps, disabled controls and reduced motion belong to this comparison. The owner selected subtle compression for a gallery comparison. Open Theme review → Jump to group → Press feedback, or the web route `/#/press`. Both Save buttons share the active theme and action. The trial adds 2% press compression to the second button and respects reduced motion. The owner approved this strength on FilledButton. The IconButton.filled pair compares the same timing and strength with the current Material feedback on a smaller control. The owner found the small control acceptable and noted that a finger covers much of the visible compression.

## Combined Flutter review

| Phase | Output and decision |
|---|---|
| Build | Interactive examples in the gallery for all twelve groups. Preserve the existing press comparison. |
| Preview | Open Theme review → Jump to group → Motion gallery, or use the web route `/#/motion`. Try groups in sequence with the footer arrows or jump directly from the index. Use the sun or moon button to switch the theme. |
| Changes | Collect feedback in one pass using the group name and gesture. Replay the affected examples after adjustments. |
| Finalize | Record which behaviors to keep, revise or skip. Select the reusable API and package boundary after review. The host screen owns the action and its result. |

FilledButton compression has owner approval at 2%. Keep the small-icon observation with group 1. All twelve groups are ready for the combined owner preview. The gallery suite passed 71 tests on Flutter 3.50.1, including light and dark traversal, deep links, gesture interruption and state checks. The web release compiled and the simulator opened the gallery index. Physical-device feel and lower-end frame pacing require separate evidence.

## Group 4 · Second preview

The first combined review identified the screen transition as too basic. The original Hero option moves the photo and title on a conventional page push. Card expand starts at the tapped card’s measured bounds and animates the clipped surface, photo height, category and title together. Detail copy and the back control appear later in the same route animation. Opening another trail starts at its own list position.

Compare the same trail in both modes. In Card expand, pull the photo down slowly, reverse direction, then release. A short pull settles back into the detail. A longer pull or downward fling returns to the originating card. Edge-back and the explicit back button are also available. Reduced motion opens the detail directly. The owner prefers Card expand and requested a fix for a blink at the end of its return.

## Combined refinement pass

The next owner decision is a single review across all twelve groups. The existing gallery index and previous/next controls lead through the full set.

| Group | What to try in this pass |
|---|---|
| 1 · Tap and hold | Keep the approved 2% press on the two button examples. Release an unlock early, watch the fill retreat, then immediately try again. A fresh hold still takes the full duration. |
| 2 · Selection | Slide the plan card under your finger, reverse before release or change plans using the tabs. Follow the title, icon and notes as one entry. Toggle the notes while the panel is moving. |
| 3 · Menu reveal | Keep the reversible reveal. Open a chapter as soon as it becomes available, or close the menu partway through its stagger. |
| 4 · Navigation | Open any trail in Card expand and return by the back control, edge swipe or photo pull. The list card stays painted under the shrinking surface and the returning glyph matches the visited card. |
| 5 · List changes | Move a deck from its menu and follow both affected rows as they exchange places. Compare that with direct drag. |
| 6 · Reading | Scroll between stops and reverse direction. The progress indicator follows the scroll offset. On a wide screen the rail follows the current stop. |
| 7 · Sheet and keyboard | Keep the native sheet interaction. Drag to a detent, scroll the sheet, type a note and dismiss. Reopen to verify the note persists. |
| 8 · Loading | Compare fast and delayed arrival, then fail a refresh after one success. The frame and last usable photo provide continuity through retry. |
| 9 · Notices | Archive two notes, then undo one while the list moves. Track the inbox item and the matching notice. |
| 10 · Text and live values | Redirect the reply mid-stream. Change the tide again while the waterline moves and compare its position with the displayed number. |
| 11 · Pan and zoom | Tap zoom twice before the first move settles. Switch distant landmarks and touch the map mid-flight to take control at its displayed position. |
| 12 · Favourite and wind | Double-tap the photo and follow the heart to the save control. Unsave during travel. Change the wind twice to check its response in flight. |

The owner accepted this combined preview. The approved [first five interactions](reuse-proposal.md) run through the public package API in their original groups and on the combined `/motion/reusable` route. Simulator, browser and widget-test evidence apply to this gallery preview.

Verification on 5 December 2026 used the full Flutter gallery suite (88 tests), light/dark itinerary tests, the release web build and the iPhone simulator. In a Chrome capture of the back-button return on the original release, the source photo area became a uniform background for one captured frame. The same capture on the revised release retained image detail in all 37 frames. The focused test also checks the visited icon during the final handoff. [Original blank frame](navigation/return-review/before.png) · [Revised landing](navigation/return-review/after.png).

**Second reusable delivery** → Reading library (`/#/motion/library`) brings list mutations, retained async content and streaming text into one flow. The original queue, loading and live-data groups use the same optional package entry point. The owner approved all three interactions.

**Third reusable delivery** → Trail planner (`/#/motion/trail-planner`) combines favourite transfer from a trail card to the app bar, group size controlled by tap or repeat, and a reversible hold-to-confirm action. Original hold and ambient demos use these same package APIs. The owner approved all three in the combined preview on 5 December 2026.

**Flutter Way delivery** → The owner approved page indicators and the looping carousel in Carousel workshop, followed by the drag panel, directional shimmer and action feedback in Offline trail pack. Across the original gallery and Flutter Way studies, all 16 selected reusable interactions are approved. The [implementation checklist](reuse-proposal.md#flutter-way-api-review--5-december-2026) records each decision. The archive transition remains an optional study.
