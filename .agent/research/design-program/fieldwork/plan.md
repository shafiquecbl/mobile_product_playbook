# Fieldwork · visual demo plan

Build a local weekend walking guide with the approved Soft Surface light and dark Material themes. The traveler discovers a walk, saves it, prepares a field pack, schedules a provisional departure and reads a field note. Keep choices in memory across tabs. Use the existing gallery project, bundled landscape artwork and fonts, a dedicated Flutter entry point and a gallery link. No account, permissions, payments, AI or network requests are needed.

| Destination | User task and visual hierarchy | Interactions |
|---|---|---|
| Explore | Photo-led destination carousel, shortlist action and a compact trail guide with expandable photos. Use actual distance, time and terrain in the cards. | Looped SoftCarousel with integrated SoftPageIndicator and parallax, SoftFavouriteTransfer to the trip destination, SoftExpandCard to trail details, SoftPress on the commit action. |
| My trip | Saved walks, party size, date, itinerary status and field pack. Empty state leads back to Explore. | SoftAnimatedList with undo, SoftHoldToRepeat, date picker, SoftHoldToConfirm, inline feedback. SoftDragPanel, SoftShimmerHint, SoftAnimatedValue and SoftActionFeedback on the pack. |
| Journal | Read or write a local field note. Switch between the written entries and a narrated trail briefing. | SoftSwipePanels, SoftReveal, SoftStreamingText and SoftAsyncContent with a local replay. Draft, validation, add and empty states belong to this screen. |
| Field manual | Adjust appearance and inspect controls used throughout the demo. The approved 39 groups and 131 Material types, including desktop and legacy controls, remain individually reachable here. | Reuse the real, interactive themed controls from Theme review and the searchable Material catalogue. Use native dialogs and action buttons for app information. |

Use existing package theme roles, readable photo overlays, flat cards and radius from ThemeData. Give each screen one clear primary action. Keep the main flow practical and let specialist SDK variants live in the manual. Use ValueNotifier for discrete local state, animate continuous motion through existing listenables, and dispose owned resources. Verify the full connected path, collection changes and retained inputs, light/dark, narrow layout and reduced motion. Build a release APK and open the demo on available Android hardware.

The practical review also includes a Trail desk for departure time, equipment, pacing and a paginated stage table. Observation studio combines an image grid, a category, suggested tags, a time, a confidence slider and a review sheet, then writes the observation into the same journal. Open Field tools from a walk detail for interactive landmark zoom, a wind study and scroll-linked reading. Field manual links to the motion studies for side-by-side review of specialist examples including the optional archive study.

## Review paths

| From | Try | Expected |
|---|---|---|
| Explore | Save the visible walk, swipe the loop, open a trail card and return | The trip badge updates. The image, dots and label agree. Back returns to the selected card. |
| My trip | Choose a departure date, change party size, hold to confirm | The date and walking party belong to this itinerary. Changing a planning choice clears confirmation. |
| My trip → Offline field pack | Expand, reveal sizes, select files, save and return | One action moves from preparation to ready. The trip shows the saved file count. |
| My trip → Trail desk | Change departure time, apply gear settings, search and page through stages | The table uses matching stages. Reopening the desk retains the current settings. |
| My trip → Plan a weekend | Pick a date range and meeting point, enable the packing reminder, review and save | The departure updates and My trip shows the saved meeting point, nights and reminder. |
| Journal → Trail briefing → Field handbook | Search for a trail guide, pin it and add its observation to the journal | The Pinned tab retains the guide and the observation is available under My notes. |
| Journal | Write a short note or finish an observation in the studio, then swipe to the briefing and stop it | Both entry methods feed the same journal. The stopped briefing keeps the text already received. |
| Field manual | Change brightness, browse theme groups, search for RadioListTile and open it | Existing controls and examples use the same active theme. The index exposes all 131 approved Material types. |

[Coverage by widget and motion](coverage.md) · [Android system gesture and TalkBack evidence](../motion/android-accessibility-review.md)

## Review build · 5 December 2026

Flutter 3.50.1. The package passed 97 tests and the gallery passed 127 tests. Both analyzers passed. The release web build and arm64 Android build succeeded. The Android APK SHA-256 is `b1a63d37e07305af97202870aad24c2bbb92d948f7b7a807efa2f763eb1dfddc`. The installed app starts in Explore. The gallery web entry remains available at [Fieldwork](http://127.0.0.1:8374/#/fieldwork).

The browser walkthrough saved a walk, opened the itinerary, changed appearance in Field manual and returned to the same journey. [Light](evidence/explore-light.png) · [Dark](evidence/explore-dark.png). The phone walkthrough opened the weekend planner and the field handbook. The final handset pass checked the floating label in the briefing after adjusting its top inset and returned to Explore. [Samsung Explore](evidence/samsung-explore.png) · [My trip](evidence/samsung-trip.png) · [Briefing](evidence/samsung-briefing.png) · [Handbook](evidence/samsung-handbook.png).

Trip data lives in the current session. The open performance check requires a separate lower-end handset. [Device evidence and restoration](../motion/android-accessibility-review.md).

## Owner review · 7 December 2026

- [x] The owner reviewed Fieldwork and approved the widgets and motion together across the connected demo.
- [ ] Lower-end Android frame pacing remains pending until a handset is available. Repeat the card return, carousel loop and panel collapse. [Hardware review](../motion/android-accessibility-review.md#hardware-pacing-coverage).
