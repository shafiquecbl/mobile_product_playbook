# Single-screen reference transfer trial

## Setup

The fresh operator received the distributed mobile-app-design skill unchanged, the Lisbon disruption scenario and a single-screen deliverable. It was explicitly asked to select a real shipped mobile app, inspect a verifiable frame independently and transfer its structure into a plain layout. The earlier designs and their reference choices were withheld by instruction. This tests the effect of those additional task instructions. The earlier open-direction run documents the baseline; this is not a controlled comparison of models or seeds.

## Checks fixed before seeing the design

1. Verify which app, platform and product state the reference depicts from the publisher or another traceable source. Check that the displayed pixels are the original or a documented crop.
2. Compare actual screen content at equal widths. Check the navigation, alignment, information per viewport and placement of the useful action. Record any meaningful departure and its consequence.
3. Check that the new information is accurate and legible in a mobile viewport. Evaluate the requested static structure separately from production behaviour and owner preference.

## Result

The operator chose the KDE Itinerary timeline. The publisher identifies the app as shipping for Android; the original PNG and the Play listing asset have identical SHA-256 values. The [comparison](comparison.png) contains both complete 480 × 720 frames at 1:1 scale, verified by pixel comparison. The [source record](provenance.md) includes links and identifiers.

The operator carried over dated booking panels, visible rail stops, chronological order and the later stay. Wayfare deliberately adds booking actions and makes the changed time more prominent. Navigation still differs: KDE places the title in the toolbar and Wayfare adds a separate back row and title block. Measured from the top of each frame, the first record starts around 83 px in KDE and 203 px in Wayfare, which uses 120 more pixels before reaching the first booking. The actual brief contains fewer records; the extra title space remains a distinct design choice.

Both booking actions fit within a 720 px high window at 480 and 360 px width. The supplied HTML is a static structure study. Interpret this as evidence for requiring a task-matched mobile frame and a same-size comparison before art direction. The test does not establish aesthetic approval or automatic compliance by the unchanged skill.
