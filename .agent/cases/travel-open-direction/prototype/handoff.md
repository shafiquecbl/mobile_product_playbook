# Wayfare · Lisbon

Open [index.html](index.html) in a browser. The demo opens on Friday morning, 12 June 2026, after the railway's 07:42 update and before departure. All bookings, people, addresses, times and references are fictional. Fonts, imagery and interaction work offline.

## Traveller and flow

Inês Martins has a booked weekend in Lisbon. At Porto Campanhã she needs the time she should now board, a seat reference if asked, and a way to remember she has checked the change. The station context and preference for one-handed lookup are design assumptions. No traveller interviews were conducted.

1. **Itinerary** shows the current departure, previous time and booking link together. Hotel check-in follows in chronological order. Knowing the next departure is a sufficient stopping point.
2. **Train booking** shows the departure and arrival stops, reservation Q7L4KD, coach 3 and seat 42A. **Hotel reservation** supplies the address, check-in window and confirmation CM-4827, the traveller's next lookup after arrival.
3. **Departure change** opens from the affected train or the itinerary. The 09:10 → 09:45 update applies immediately. Opening or leaving the record preserves its unread state. “Mark as reviewed” acknowledges this revision on this browser. The return link takes the traveller back to the origin. “Mark as unread” reverses the acknowledgement.

## Visual direction and sources

A pocket rail itinerary puts the next departure on an ink-blue ticket. A dense equal-weight timeline gave the hotel the same priority as the changed train. Here the hotel stays in one ruled row and the revised time becomes the focal point. The destination uses Instrument Serif; times and controls use DM Sans. At 390px, page insets are 22px, the booking stub is 52px high, and every action has at least 44px of height. The home stamp uses an archival image as destination identity. Hiding the stamp leaves the full task intact.

| Inspected frame | Decision carried into Wayfare |
|---|---|
| [TripIt sample itinerary frame](reference/itinerary.png) · [publisher](https://help.tripit.com/en/support/solutions/articles/103000063427/) | The visible dated sequence pairs times with recognisable trip records. Preserve chronology and direct access, and compress the already-booked trip to its two meaningful items. |
| [National Rail departure results frame](reference/departures.png) · [publisher](https://www.nationalrail.co.uk/help-and-assistance/how-to-use-live-departures-and-arrivals/) | Each service unites current status, departure, destination and details. In a personal itinerary the changed time gets more space, with the hotel below. The stills establish information order. Acknowledgement, error handling and Back behavior are original decisions. |
| [Lisboa, Praça do Commercio](https://www.loc.gov/pictures/item/2017660249/) | Photoglob Co., circa 1890–1906, Library of Congress, LC-DIG-ppmsca-52710. The catalog lists no known restrictions on publication. The local [image](assets/lisbon.jpg) crops the border and maps the archival colors to cream and blue. |

For implementation, use the [enclosed usage guide](reference/mobile-design-usage.md) with the selected frames above. Map the page to warm paper #F7F4EA, body ink to #192F4D, secondary text to #52616C, next departure and primary action to #1B385E, and change emphasis to #FFB596 on blue. A word or icon identifies status in addition to color. Original line icons are inline. Local [DM Sans](assets/DMSans-OFL.txt) and [Instrument Serif](assets/InstrumentSerif-OFL.txt) include their SIL licenses. Public references inspected 8 December 2026.

## State and implementation

Navigation uses real links with a history entry for each destination. Back returns to the originating control within the session. The booking owns its schedule. Review status is a separate, revision-specific local storage value. Reload reads the stored value. The revised departure survives an unread/reset or failed acknowledgement. If a write fails, an inline alert identifies the error and leaves the action available to retry. A subsequent railway revision would require a new revision ID and fresh unread state. The demo ships a single static revision.

## Prototype evidence

Matched 390 × 844 CSS-pixel frames: [Itinerary](captures/01-itinerary.png), [Train](captures/02-train.png), [Change](captures/03-change.png), [Reviewed](captures/04-reviewed.png), [Hotel](captures/05-hotel.png).

Desktop Chrome 158.0.8127.108 opened the local file with network disabled and reduced motion enabled. An operator replayed itinerary → change → Back, train → change → review → refresh → train → itinerary, hotel and return, undo, and a rejected storage write followed by retry. Keyboard entry reached the named change link and Back restored focus. The duplicate-click replay preserved the review. No transitions require motion.

At 320 CSS pixels and a 200% root text setting, all four destinations fit horizontally and interactive targets retained at least 44px height. During review, the train's stop connector was extended to meet both markers and the undo action was moved away from the commit position. Both affected paths were replayed. Contrast against paper is 12.27:1 for body ink and 5.81:1 for secondary ink. The change link on blue is 6.93:1.

The captures document the chosen direction. Native safe areas, Dynamic Type, VoiceOver/TalkBack announcements, production data freshness and traveller usability still require a build or participant study.
