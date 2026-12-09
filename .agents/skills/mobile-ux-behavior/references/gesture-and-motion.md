# Gesture and motion checks

Use the task's real object and meaningful end state. Select the checks for the interaction under review. A paper walkthrough specifies behavior. Use a runnable target to claim it occurred and a recording or device trace for a claim about timing or smoothness.

## Gesture, release and interruption

1. Identify the object, its starting value, the drag handle or touch region, and the gesture the surrounding view already owns. Describe what follows the finger, what previews the destination, and exactly when a change becomes final. For an ordinary button that commits work, press it, move outside and release, then deliberately activate it. Check the first attempt can be abandoned.
2. From the same start, try a slow short move and a fast release, reverse direction before lifting, then cancel. In a scrollable surface, start a normal scroll over the object and try the intended manipulation separately. State which view receives each input and when. Define release behavior appropriate to the object. A quick flick can dismiss a sheet. Speed alone should not send a row to an unintended position.
3. If the object continues moving after release, catch it **while it is settling** and redirect it. Trace the object from its current position to the new destination. Check for a jump, two commits, a stale finish callback or a lost edit. Record final value, focus, feedback and whether input is available. Mark unexercised physical behavior for touch-device replay.

## Equivalent routes

Give the same object a discoverable route using taps alone, such as selecting an item and then its destination. Match the selectable range and precision, including a middle position or a non-preset value. Repeat the same task without a sustained hold or a path gesture. Provide names/actions for assistive input. Trace focus to the moved item or a logical survivor, announce the meaningful new state and try the next action from there. Record what requires a keyboard or native screen reader replay. A keyboard shortcut alone leaves touch-only users without a route.

## Decide whether movement helps

Name what the movement communicates, how frequently the task repeats and when the next action can start. Compare normal playback with immediate feedback on repeated use. Keep motion when it explains a consequential change. Remove or shorten it if it delays repeated work without adding information. In reduced motion, use an immediate state, position label or another stable cue for the same outcome. Repeat and interrupt the transition in both modes. Check final content, focus, pending data and availability of the next action even when an animation never runs.

Method sources include [Emil Kowalski's gesture, prototype and animation procedures](https://github.com/emilkowalski/skills/tree/64eb3deb9a5fbfa041faf783e0bc3fd635872e9c/skills), [W3C on dragging alternatives](https://www.w3.org/WAI/WCAG22/Understanding/dragging-movements.html) and [Android accessibility actions](https://developer.android.com/develop/ui/compose/accessibility/semantics#custom-actions). The steps above can be run offline.

## Changes without a drag

Trace one real action from rest through press, visible change and return. Identify the object the person is tracking and what should stay anchored: the selected record, input, reading position, focus or available action. Choose feedback for the outcome. A selected option, a wrong answer and a pending submission carry different meanings. For a route opened from a specific object, check the relationship on entry and Back. For repeating hints or decorative animation, keep a stable accessible action and stationary layout. Exercise background, offscreen and reduced-motion states. Pause the effect while hidden and confirm input is immediately available on return.

Exercise a short → long → short label, a switch of content, or a reveal in its normal entry path. Capture the start, an intermediate frame and the settled screen. If a picker obscures the change, inspect what the person actually sees after dismissal. Look for jumping neighbours, clipped text, stale state on a fast reversal and delayed input. Replay with reduced motion. Immediate state changes can work well when the object and outcome stay clear. Record what was observed and which aesthetic choices belong to this product.

## Mixed scroll axes and state changes

When a row scrolls horizontally in a vertical feed, mark where each gesture starts and which region should respond. Try a horizontal drag, a vertical drag starting on the row and a diagonal drag. Reach the final item and return from detail. Verify the selected item, both scroll positions and the last row's clearance under persistent controls.

When an animated selection changes the content, indicator or copy together, choose a nonadjacent item and reverse during travel. Observe the intermediate and settled states, repeat with motion reduced, and compare the accessible selection with the visible content. A producer's prototype can establish the intended movement. A running target is needed to establish interruption and gesture behavior.

## Navigation and arrival

Select the parts that could change this flow. Sketch or replay the same item across the relevant moments. A screen recording proves visible continuity. A working target is needed to check real input, history, saved data or frame time.

- **An item opens another surface.** Start partway down the list. Name the item's persistent ID, visible origin and intended destination. Trace the shared object or use a simple cut when the origin is offscreen, recycled, or the visit starts from a deep link. Show the actual previous destination during a Back preview where supported. Begin Back and cancel, then repeat and commit. Record the route, selected ID, scroll anchor, focus and next available action after each. Repeat with reduced motion, an explicit Back control and, when applicable, a compact → expanded → compact layout change. Inside a two-pane view, decide whether Back changes selection, hides a pane or exits the route.
- **Content arrives in stages.** Specify the first visible frame, the first useful action with its required data and which secondary items can arrive later. Try a fast cache hit, a delayed response and an unavailable asset. Keep known dimensions or an existing reading anchor. Tap the primary action while secondary content enters. Record when it works, where the tap lands and whether any action unexpectedly moves, waits or fires twice.
- **The system also moves.** Identify the owner of the gesture or clock, such as system Back, a scrolling child, the soft keyboard, or a media player. Test the first Back or cancellation at the innermost level, then the next. Keep the focused field, draft and action reachable when insets change. Background during a transition and return. Record the recovered destination and meaningful task state. On reduced motion, show that state without automatic travel. Mark any unexercised OS behavior for a physical-device replay.

Sources for these checks include [Android predictive Back](https://developer.android.com/design/ui/mobile/guides/patterns/predictive-back), [Apple’s zoom transition and source identity demonstration](https://developer.apple.com/videos/play/wwdc2024/10145/), [Android list-detail layouts](https://developer.android.com/develop/adaptive-apps/guides/list-detail), [startup display milestones](https://developer.android.com/topic/performance/issues/launch-time), and [keyboard insets](https://developer.android.com/develop/ui/views/layout/sw-keyboard).

### Inspect everything that survives a transition

Inventory the objects visible at both ends of the change, including text and metadata alongside artwork. Give each a role: persist at the same anchor, travel or reflow with its object, or leave and enter at a deliberate point. For an ambient or physical illustration, identify what stays attached and what takes time to turn or settle. Track the currently presented position, direction and speed when a new target arrives. Replay both directions, a reversal before settling, and reduced motion. Inspect an early frame, a midpoint and the final state for vanishing labels, duplicate text, flips, or a stale selected value. Record what the prototype actually demonstrates.

## Coupled views and sensor-driven feedback

If scrubbing changes several views, drive their labels, imagery and selections from the same value; scrub forward, reverse and reset. If a static panel repeats the form of a slider, check that its affordance reads differently. For movement controlled by a sensor, test recognition and rendering independently. Map a known input to each state, cross the threshold twice, and interrupt a loop as it returns to idle. Preserve meaningful position or pose across the join and offer a static representation of the measured value. A fallback action should still work when permission is denied or recognition fails.
