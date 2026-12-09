# Independent transfer trials · 28 November 2026

See the [study and render measurements](../../03-04-mahsa-redesigns.md#fresh-operator-and-render-checks) for the assessment. The following accounts are the operators’ as-returned desk decisions.

## UX and behavior

**Supplied brief**

A mobile repair dispatch app currently shows each open ticket. A proposed home screen groups alerts by building and shows one line about the predicted next visit. The author demonstrates a completed visit in the old design and an active visit in the new. A dispatcher normally needs the next action for Building B, but a broken-lift alert was filed under the wrong building. Two shifts share the desk, and ETA sync can be delayed. Decide how to compare the flows and what you would ship. No running product is supplied.

**Returned readout**

# Repair dispatch home decision · 28 November 2026

Keep the open-ticket list as the release default. Prototype a building view alongside it. The reported demonstration changes both layout and visit state. Review completed-visit lookup separately if dispatchers use it for handover.

## Matched paper walkthrough

Reset both sketches to the same 390 × 844 phone, active shift, dispatcher permissions, scroll position and records. Example data and control labels below are fixture assumptions. At 09:15, #41 in B needs a call to the caretaker before arrival. #52 is a broken lift filed under A whose original report says “Building B, east lift.” #53 is another A ticket. Give both designs the same visit and ETA data.

Ask “What should you do next for Building B?” Then reset and ask “The caretaker at B says the east lift is broken. Find the report and get it to the correct building.” Success means identifying the call, and then correcting the existing #52 with the original report intact. Count reveals through the same endpoint. The following are predicted paths from text sketches.

| Path | Immediate goal and first cue | Expected action and feedback | Cost or uncertainty |
|---|---|---|---|
| List, routine | Find B. Home shows “#41 · B · caretaker visit.” | Open #41. Its next action reads “Call caretaker before arrival.” Back restores #41 and list position. | One open. A ticket title alone may leave the next action unclear. |
| Grouped, routine | Find B. B’s card shows “#41 · Next action: call caretaker before arrival” with a separate estimated visit time. | Read the action on home. The ticket link opens #41 if verification is needed. Back restores B. | Zero opens for the answer. An ETA-only line would still require an open. |
| List, exception | Find “broken lift.” The title appears beside A on #52. | Open #52 and compare its original report to the filed building. | One open to reach the discrepancy. |
| Grouped, exception | B’s preview mentions #41. Its “1 open ticket” suggests B contains the relevant work. | Expand B and find only #41. Expand A to reveal “#52 · broken lift,” then open #52. | Two extra reveals on this plausible route, with no cue pointing from B to A. Extra scrolling depends on layout. |

**Repair and replay.** Add a visible “All open tickets” control to the grouped home. Replay from B → all open tickets → #52. The title becomes discoverable after one reveal. In either design, choose “Change building” on #52 → B → “Save building.” Back before saving preserves A. After confirmation, show “#52 moved from A to B,” return to the prior position with a link to #52 in B, and restore focus to the originating row or building. Reopen #52 and check B against the original report. Shift two must see the same confirmed assignment after signing in. If the save receipt is missing, show pending on #52 and check its authoritative assignment before offering a repeat.

**Preview dependency.** Engineering must tie the action, ETA, last successful update and source ticket to the same authorized visit. Delayed sync should show “ETA awaiting update” and timestamp the last known estimate. Missing ETA leaves the confirmed action visible. Opening the source permits checking or correcting the underlying dispatch record. Reopen after correction, then after a genuine schedule update, and check the preview follows each confirmed change. Filter previews by the current dispatcher's access on shift change.

**Next step** → Design and QA should run the same resettable fixture with dispatchers from both shifts, alternating design order. Record first unaided action, wrong building opens, recovered ticket ID, final assignment after handover and interpretation of a stale ETA. Promote the grouped view if it saves routine opens and both shifts can recover #52 unaided and identify the delayed ETA. Touch, focus restoration, permissions, sync and persistence still require a working candidate.

## Visual design and accessibility

**Supplied brief**

A library app lists six pickup options at 320 × 640. Design proposes photo cards, a gradient header and a floating Reserve action. The proposal uses short names and available stock. The actual options include North Riverside Community Library, South Riverside Community Library, one unavailable branch, and one missing photo. Readers must compare pickup time and branch, including at enlarged text. Give a specific comparative design handoff with decision and acceptance criteria. No renderer supplied.

**Returned readout**

# Choosing a pickup branch

Use a single-select list with the full branch name above its pickup time and an inline Reserve button after the sixth option. Readers need to distinguish North from South and compare when each can supply the book. Photography earns space if recognizing a building materially helps readers choose the correct branch. Test that hypothesis separately from asking which version looks better.

## Matched specimens

Assume a light-mode phone, 320 × 640 logical units of usable viewport and no specific OS. Use this fixture in this order in both versions at 100% and 200%. Names and times beyond the supplied brief are illustrative.

| Branch | Pickup line | Photo |
|---|---|---|
| North Riverside Community Library | Today, 4 pm | Present |
| South Riverside Community Library | Today, 2 pm | Present |
| Hill Library | Unavailable | Present |
| East Library | Tomorrow, 9 am | Missing |
| Park Library | Today, 5 pm | Present |
| West Library | Friday, 11 am | Present |

**A · Proposed cards.** Use one full-width column, an 88-unit decorative photo above each text block, a gradient behind “Choose pickup branch” and a floating Reserve button. Leave the missing photo slot empty in this specimen. Reserve the bottom inset plus the actual button and margin so the last row can scroll fully above it.

**B · Comparison list.** Keep the order, title and text blocks. Remove the photo slot, use an opaque header and place Reserve in the scroll flow. Branch names share a leading edge with their pickup lines. A trailing radio indicator and the full row form one control. Hill stays in sequence with the visible word “Unavailable.” Selection fills the indicator. The trade-off is that reserving a branch near the top requires scrolling to the end.

| First viewport | A, cards | B, list |
|---|---|---|
| Default | Estimated 2 complete, North and South, then part of Hill | Estimated all 6 complete, including Hill's status and West's time |
| 200% type | Estimated 1 complete, North, then part of South | Estimated 2 complete, North and South, then part of Hill |

These are layout budgets. At default, allow a 64-unit header, 72 for A's bottom control and margin, 96 for each long text block and 72 for each short one. At 200%, budget 96 for the header, 96 for A's control and margin, and 256 per long text block. Allow content to expand beyond every estimate. To isolate the cause, duplicate B and add only the 88-unit photo slots, then add the gradient, then float Reserve. The slots alone consume 176 units across the Riverside pair. A gradient alone changes no geometry. In a rendered replay, record complete rows, visible branch/time labels and the first partial item after each change.

## Implementation and acceptance

Use system sans, a 20/26 semibold heading, 16/20 semibold names, 16/20 regular time/status and a 16/20 semibold action. Use 16-unit side margins, a 4-unit name/time gap and 12-unit vertical padding. Allow unlimited wrap, automatic height and at least a 48-unit input target. Use white surfaces with #222222 text (calculated 15.91:1). Use #005A48 for selected indicators and focus on white, and white Reserve text on #005A48 (8.22:1). Outline a focused button outside a white offset. The system font and radio need no bundled assets. For A, production photos require library-cleared rights. Hide decorative photos from assistive traversal. Keep gradient text on an opaque white backing.

| Replay | Acceptance | Evidence and owner |
|---|---|---|
| At both scales, ask for the earlier Riverside pickup. Then ask for East without its photo. | Reader can compare both full Riverside names and times, choose South at 2 pm and read East's time. No truncation, overlap or horizontal scrolling. | Designer to record actual counts, labels and partial items from both renders. Reader task pending. |
| Try Hill, select North, switch to South and reserve. | Hill cannot be selected. Only South is selected on submission. Reserve becomes available with a valid selection. | Engineering to verify state and submission in the build. |
| Scroll and move focus forward/back between West and Reserve at both scales and with navigation insets. | Last control, its focus indicator and the action are visible in turn. A scrolls clear of the overlay. B's button follows the last row. | Device QA pending, including testing A over a bright and busy photo. |
| On the supported OS, traverse from the heading to the six options, change branch and activate Reserve. | Each row is spoken once with full branch, pickup time or unavailable status, role and selection state. Reserve announces as a button. Confirmation identifies South and its time. | Accessibility QA to record actual VoiceOver or TalkBack output and focus on confirmation. |

Next step → Render both versions using the same six records and replace the estimated viewport counts with observations at both type sizes.
