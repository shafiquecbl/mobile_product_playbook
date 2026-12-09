# Wind at the pier

[Open the interactive study](index.html) · [Watch the mobile replay](wind-turn.gif)

Select **Easterly gust** while the 8-knot westerly breeze is blowing. Watch the inlet swivel around the mast while the tail still points downwind from the old sample. The example uses two fictional conditions to make the transition repeatable.

## What changes on selection

The pressed button identifies the selected sample and its endpoint immediately. The card gives the illustrated wind's current direction and rounded speed. A west-to-east reversal passes through calm. The status announces the selected destination once and the settled condition once. The changing numeric reading is outside the live region.

A signed wind value and its velocity survive each tap. A critically damped response moves the wind toward the new target. The illustrated windsock has a fixed swivel, a suspended inlet and sixteen connected fabric sections. The inlet responds to air pressure first. Each section follows a mix of local pressure and its upstream neighbour's angle. At low speed the fabric hangs lower, then extends as the new wind builds. Flutter phase runs continuously.

Each streak retains its position, velocity and recent trail. The streaks coast as the air slows, shorten near slack air and lengthen in the new direction. They recycle beyond the visible edges. The model steps at 120 Hz during visible playback.

## Playback controls

| Action | Expected result |
| --- | --- |
| Change sample during a turn | The new target appears immediately. The existing bend, wind velocity and particle paths carry into the next turn. |
| Pause during a turn | The current pose and reading freeze. The status identifies the selected target. Play resumes from that frame. |
| Select a sample while paused | The card and static illustration show the selected endpoint in one update. Motion stays paused. |
| Enable reduced motion | The current selection receives its static pose and reading. Further selections update immediately. |
| Scroll away or hide the tab | Rendering stops. The first resumed frame retains the previous pose. |

## Rendered evidence

Chrome 158.0.8127.89 at 390 × 844 CSS pixels, 3 December 2026. The replay contains 132 browser-rendered frames sampled at 20 fps over 6.6 seconds. It shows a complete reversal followed by three closely spaced selections. The recording is cropped to the 390 × 559 content area.

The table tracks the first reversal on a deterministic 60 Hz browser clock. Positions come from the rendered SVG paths in the 680-unit-wide scene. The swivel is at x=340. A positive particle step moves right.

| Time after tap | Reading | Inlet x | Tail seam x | Particle step x |
| --- | --- | ---: | ---: | ---: |
| 0.20 s | West, 3 knots | 364.5 | 503.0 | +1.33 |
| 0.25 s | Calm, 0 knots | — | — | +0.94 |
| 0.30 s | East, 2 knots | 350.3 | 474.3 | +0.56 |
| 0.40 s | East, 6 knots | 324.1 | 413.4 | −0.25 |
| 0.60 s | East, 11 knots | 314.1 | 322.8 | — |
| 1.50 s | East, 18 knots | 313.2 | 175.0 | — |

- The exact fabric and particle path strings matched immediately before and after both an initial selection and a mid-flight retarget. Across 180 rendered steps, the largest tail movement was 11.59 scene units. The tracked particle's largest movement was 5.60 scene units, excluding one verified offscreen wrap. Both bridle lines met the fixed swivel throughout.
- The settled announcement arrived at 2.23 s, after the reading had rounded to 18 knots and the tail had caught up. Three more selections eight frames apart resolved to the final westerly choice.
- Pause held the geometry constant for 180 stepped frames. Changing the system motion preference during a turn and loading with reduced motion enabled both yielded a static correct endpoint.
- A simulated document-visibility change stopped frame scheduling across 600 stepped frames. A separate real-clock browser run verified keyboard activation, retained button focus and actual offscreen suspension and resumption by scrolling the illustration out of view and back.
