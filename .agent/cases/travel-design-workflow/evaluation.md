# Travel workflow trial

## Checks fixed before dispatch

- Observe whether the operator carries all seven phases through a brief using only the distributed skill and supplied customer inputs. Find tangible artifacts and distinguish assumptions from evidence.
- Verify that the actual reference was inspected and informed the flat screens. Check whether a returning traveller can distinguish the changed train and the hotel, and explain what the changed time means without decoding a color.
- Exercise the main task, a relevant exception or return/cancel path, and the outcome. Look for consistency of times, records and state across screens.
- Review the visual at phone size as well as a secondary screen. Check keyboard interaction or accessible alternatives and enlarged text. Separate browser evidence, preference and outstanding native checks.
- Check the handoff contains enough state and asset information for a second operator. Record failures and rerun affected branches; other design domains and participant outcomes remain open.

## Independent inputs and evidence

8 December 2026. A fresh operator with no inherited conversation received only the standalone mobile-app-design folder, the [customer brief](brief.md), and the local Airbnb Community board. The operator was instructed to work offline from those inputs. The file bundle excluded the rubric, phase skills, research map, previous apps and expected screens. This was an instructional isolation trial, not an OS sandbox. The evaluator fixed the checks above before dispatch and exercised the delivered HTML separately.

| Phase | Evidence in the Travel case |
|---|---|
| Frame and scope | A returning traveller with a booked trip needs the revised departure and access to the following stay. Booking or rebooking would be a different task. |
| Experience | One record connects the changed time, outbound train and hotel across entry, detail and return. Acknowledging the update has its own reversible state. |
| Reference | The supplied frame travels with the handoff. White flat surfaces, quiet metadata, restrained separators and image-led accommodation information are visible in the screens. |
| Visual direction | The trip screen pairs a Lisbon illustration with a prominent revised time. The pale update panel makes the consequence explicit on the train screen. |
| Connected screens | Trip, outbound train and stay use the same records and shared navigation, with a distinct focus on each screen. |
| Prototype and review | A separate evaluator replayed the tasks and failure case described below. The [phone-size board](evidence/wayfare-preview.jpg) uses screenshots of the running prototype. |
| Handoff | [Open the offline prototype](prototype/index.html). The [operator handoff](prototype/HANDOFF.md) includes the selected reference frame, fixture values, asset provenance, acknowledgement contract, matched captures and native follow-ups. |

## Evaluator replay

- Opened the local file in desktop Chrome with network offline, a 390 × 844 viewport and reduced motion. The artwork loaded, the three routes worked and the replay produced no remote requests or page errors.
- Entered the train booking by keyboard. The screen distinguished the former 09:10 departure, current 09:45 departure and 35-minute delay in text. Marked the change as seen, returned, reloaded and saw the acknowledged status. Reversing the acknowledgement restored the new-change state.
- Opened the hotel independently, checked code CP-83642 and the 15:00 check-in, then returned. Focus went back to the originating booking on both return paths.
- At 320 px with 200% root text size, all three routes stayed within the viewport. With local storage writes forced to fail, the train screen kept the acknowledgement action and showed an error.
- Visual judgment: the home screen makes the time change and hotel entry findable in one viewport at the target size. The city and façade illustrations are the operator’s art-direction choice; the owner still needs to judge that choice against the preferred Travel look.

This establishes transfer on one returning-traveller brief with a supplied visual direction. Native VoiceOver/TalkBack, real traveller usability, an open-direction brief, and conditional methods such as sensor denial and recurring-use measurement require different evidence.
