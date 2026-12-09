# Wayfare · Lisbon weekend

Open [index.html](index.html) in a local browser. The demo includes two fictional bookings and works offline. Start on the trip, open the train booking, mark the change as seen, then return and inspect the hotel.

## Product and records

Mara and Sam have booked a weekend in Lisbon. Assume Mara opens Wayfare before leaving Porto on Friday morning. She can put the phone away as soon as she knows when and where to board. Her next reason to return is the arrival station or hotel address. These are design assumptions from the brief. No traveller interviews were conducted.

| Booking | Fixture |
| --- | --- |
| Outbound train | Friday 11 December 2026, AP 124. Porto Campanhã departure moved from 09:10 to 09:45. Lisboa Oriente arrival 12:37. Booking F7K29Q, carriage 3, seats 21 and 22. All times local. |
| Casa do Pátio | Alfama, Lisbon. Check-in from 15:00 on Friday and check-out by 11:00 on Sunday 13 December. Two guests, two nights. Confirmation CP-83642. |

## Reference and direction

Use the [selected right-hand room detail, 375 × 812](reference/selected-room-detail.png) with the [mobile usage guide](reference/mobile-design-usage.md). The [complete supplied Airbnb Community board](reference/airbnb-community.png) also shows the listing-to-detail relationship. The pale board surround belongs to the presentation.

The hotel detail borrows the broad image, title directly below, secondary location and thin section dividers. The itinerary uses the inset crop from the listing frames. Search, wishlists, prices and the reserve bar belong to an earlier trip-planning task. Here, a prominent time and the explicit word “was” resolve the traveller’s immediate question. The still gives no evidence of navigation, timing or persistence. Those choices are specified below.

White surfaces, 22 px side gutters, Helvetica Neue with system sans-serif fallback, 34–36 px trip title, 21 px sections, 14–16 px details and one deep teal action. Terracotta marks a new schedule change. A seen change has a quieter surface and an explicit label. The Lisbon panorama and tiled courtyard are original raster illustrations created for this demo. The travel imagery helps distinguish trip and hotel, and carries no booking facts. Icons are original inline paths. The supplied reference is for the design handoff.

## Interaction contract

The trip is the entry point. Selecting a booking opens its detail. Back restores the invoking row and prior scroll. Opening or leaving the train detail keeps the alert unread until the traveller explicitly marks it seen. Acknowledgement records a personal reading state. The updated departure always remains in force.

The acknowledgement belongs to this booking and revision on this device. Save locally, read the value back, and only then update the label and announce it. A duplicate click on the action is ignored. The traveller can mark it unseen and repeat the flow. If storage rejects the write, retain the current status, show a retry message beside the button, and keep all booking facts readable. The hotel shares no acknowledgement state.

## Review evidence

[Trip](captures/01-trip.png) · [Train and change](captures/02-train.png) · [Acknowledged train](captures/03-train-seen.png) · [Return to trip](captures/05-trip-seen.png) · [Hotel](captures/04-hotel.png). All captures use the same 390 × 844 CSS px viewport.

Operator replay in Chrome 158, loaded directly from disk. Verified keyboard entry and activation, both booking routes, leaving an unread change, acknowledgement, duplicate-click suppression, refresh, browser Back and visible Back, restored focus, undo, and a forced storage failure followed by successful retry. At 320 px and 200% root text, all three routes fit horizontally and exposed named controls with at least 44 × 44 px targets. Reduced-motion emulation ran with instant transitions. Hiding imagery preserved the text hierarchy. Checked text contrast on white, teal, new-change and seen-change surfaces. The lowest measured pair was 5.79:1.

The demo models a fixed Friday-morning itinerary. Live changes, ticket fulfilment and account sync are outside its scope. Native screen-reader gestures, Dynamic Type, platform Back, and behaviour with real travellers still need a native build or a user session.
