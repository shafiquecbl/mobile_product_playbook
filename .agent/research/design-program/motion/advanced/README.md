# Soundings harbor log

[Open Soundings](index.html) · [Phone capture](phone.png) · [Watch the camera change its target twice](camera.gif) · [Fifteen-topic evidence audit](../motion-repertoire.md#fifteen-topic-evidence-audit)

A watchkeeper checks a station, reads earlier reports and writes an observation while new information arrives. The three coastal stations, watch reports and service delays are fixtures. The chart is an original schematic. The browser decodes its PNG, handles input and scroll events, schedules the camera and restores the local session. All assets are local.

## Try the interaction

1. Select **East pier**, then **West basin** before the camera arrives. While the chart is traveling, drag horizontally to take over. Release to leave the chart there or use **Recenter**. The arrows also pan. The station name always describes the selected destination.
2. Scroll the harbor log until the first visible row is partly clipped. Choose **Receive reports**, immediately focus the note and type. The incoming batch prepends entries and revises the position of one existing report. Under **Replay options**, change the next batch to 40 or choose **Remove reading row**. The next surviving report takes the removed row's place when the viewport permits.
3. Select another station and return to find the original draft and range. Reload in the same tab. At wide widths the map and watch log share the screen. Shrink its height while the input has focus to inspect the editor.
4. Choose **Fail next chart** and **Refresh station**. The label reports a failed refresh and an existing chart remains available. Refresh again. Enable reduced motion during a camera move to settle at the selected coordinate. **Sound on save** adds one short tone at commit. The saved note and status also identify the result when sound is off.

## Rendered results

3 December 2026. Chrome 158.0.8127.89, desktop headless, 390 × 844 CSS pixels with browser touch emulation. The full interaction replay also passed on Chrome 158.0.8127.108, including the explicit empty-chart decode failure. The summary and visual captures come from separate runs. Coordinates are CSS pixels, and the real-clock intermediate values vary by frame.

| Replay | Observation |
|---|---|
| Editable before both arrivals | The initial station and input were usable before the 260 ms bulletin fixture. The input contained “Check at dawn” with range 6–8 and retained focus while the bulletin arrived and the PNG decoded. The successful decode used a 1040 × 440 CSS-pixel reserved chart. |
| Reversal and takeover | From center 195, the eastward move reached 414.2. At the next sample after selecting west it still reached 482.3, then returned to 360.0. A later touch caught the chart at 379.1 and moved it to 427.1. A Chromium touch-cancel returned it to the selected dock at 508.0. Subsequent data described Dry dock. |
| Group arrival, reorder and disappearance | A batch of 2 arrived with the editor focused. Two visible survivors had intermediate transform animations. Report D2-2 retained its −11 px offset after insertion and reorder. Deleting it left D2-3 at −11 px. A separate batch of 40 retained D2-3 and editor focus. |
| Resize and recreation | At 390 × 490, the focused input ended at y=461 and the visible row retained its offset. At 810 × 540, the same station and reading row remained visible in the two-pane view. Reload recovered Dry dock, “Tug on berth seven”, range 4–6, and D2-3 at −11 px. Reload left focus with the document. |
| Failure and recovery | An invalid PNG decode with no settled chart produced a text fallback. Retry decoded the asset. A second failed refresh kept the previously decoded raster, its station labels and the editor. |
| Optional sound | Five successful submissions scheduled five Web Audio oscillator starts. A muted sixth saved the note and scheduled zero extra starts. This check observed audio scheduling. Audible source-to-speaker synchronization, physical haptics and perceived comfort require device trials. |
| Mid-flight reduced motion | Changing the browser preference during travel resolved to the west boundary at 195. Selecting the east station resolved immediately to 845. The programmatic reveal and batch produced zero running Web Animations. The arrow controls panned 72 px with the preference active. |

The chart bounds keep the map surface filled, so stations near an edge can sit off-center. The camera integrates a critically damped step while retaining velocity on retarget. A pointer owns the camera until release or cancellation. The data request and report batch each capture their own owner, preventing a late arrival from modifying a different station. The list compensates its reading offset before moving visible survivors. The editor’s current value, selection and reading row are saved in tab session storage. The software keyboard and mobile operating system remained outside this browser run.

## Reading notes and Fieldcopy

[Reading notes](../index.html) now has Closed (136 px), Summary (68 px) and Open (0 px) sheet positions. In the browser replay, a spring traveling from Summary to Open reached 21.4 px before a reversal returned it to 68. An emulated touch scroll moved the inner passage 61 px with the sheet still at 0. With system reduced motion enabled, Summary and Closed took their target positions immediately. The closed passage was inert.

A separate [Fieldcopy history-cache replay](../transfer/README.md#leaving-and-returning-during-copy) navigated away during a byte copy. Browser Back returned the paused operation at its retained offset, followed by a completed copy and an independent full-reload check.

## Browser rendering cost

A second replay used Chrome 158.0.8127.108, headless, 390 × 844 CSS pixels at device scale 2. Each new page finished loading its chart before five station changes at 290 ms intervals. The two middle runs applied a diagnostic 3 px CSS blur to the map layer. The normal page uses a plain map. Chromium tracing sampled both renderer and compositor work inside the marked interval.

| Run | Frame callbacks measured | Median / p95 interval | Longest interval | Paint / raster task events |
|---|---:|---:|---:|---:|
| Plain, first | 88 | 16.7 / 16.7 ms | 16.8 ms | 181 / 202 |
| Blur, first | 69 | 16.7 / 16.8 ms | 183.3 ms | 21 / 161 |
| Blur, second | 88 | 16.7 / 16.8 ms | 16.8 ms | 25 / 202 |
| Plain, second | 87 | 16.7 / 16.7 ms | 16.8 ms | 175 / 200 |

The 183.3 ms gap merits investigation. No complete event inside that marked first-blur interval exceeded 3.2 ms, and the second blur run had a maximum interval of 16.8 ms. The trace leaves the cause unresolved. Event counts describe this engine's rendering strategy. The callback intervals do not measure presentation deadlines, device refresh, Flutter UI/raster timing, power use or user-perceived jank. The native acquisition target is the same five changes in a profile build on a slower phone and a high-refresh phone at their reported refresh rates. [Chrome rendering diagnostics](https://developer.chrome.com/docs/devtools/rendering/performance) · [Flutter performance profiling](https://docs.flutter.dev/perf/ui-performance)

## Reproduce

Open the HTML file directly for the interactive study. For automated checks, use Node with the Playwright package and a Chromium installation. From this directory run the following. Set `CHROME_PATH` to an installed Chrome executable if using system Chrome. `NODE_PATH` can select the existing directory containing the Playwright module. The lifecycle script starts and closes its own loopback server. To retain full Chrome trace JSON files, point `TRACE_DIR` at an existing output directory.

```sh
node replay.cjs
node profile.cjs
node ../transfer/replay-lifecycle.cjs
```

The [interaction replay](replay.cjs) exercises real input, actual image decode, selection, focus, history-independent tab reload and runtime motion preference. The [profiling script](profile.cjs) creates the matched plain/blur traces. The [camera recording](camera.gif) uses a stepped browser clock and scripted station selections to make the mid-flight reversal visible. It is separate from the real-clock touch and performance measurements.

## Source decisions

- The camera keeps its current position and velocity when another station takes ownership. Pointer capture, cancellation and alternative controls have separate outcomes. [Apple fluid-interface demonstration](https://developer.apple.com/videos/play/wwdc2018/803/) · [W3C Pointer Events Level 3](https://www.w3.org/TR/pointerevents3/)
- Stable record keys allow a surviving report to move. A removed reading row falls back to the next surviving record, a decision made for this log. [Bostock’s keyed transition example](https://bost.ocks.org/mike/constancy/)
- A visible viewport can shrink while layout dimensions hold. Replay viewport changes and focus now, then measure a genuine IME on the target OS. [Chrome viewport behavior](https://developer.chrome.com/blog/viewport-resize-behavior)
- Decode completion and image rejection drive chart availability. The independent delay lets a reviewer reliably interrupt the arrival in this fixture. [Browser image decoding API](https://developer.mozilla.org/en-US/docs/Web/API/HTMLImageElement/decode)
- Browser lifecycle events support recording state before suspension and identifying history-cache restoration. Native durable state requires a separately designed storage and restart contract. [Chrome lifecycle guidance](https://developer.chrome.com/docs/web-platform/page-lifecycle-api)
- Align optional sensory feedback to the meaningful commit. This browser trial measures scheduling and keeps a visible confirmation in both sound modes. [Android haptics design principles](https://developer.android.com/develop/ui/views/haptics/haptics-principles)

Search follow-up on 3 December 2026 compared the original design-system and platform routes in the [research register](../motion-repertoire.md#search-record-and-scope) with web-platform input ownership, visual viewport resize, lifecycle, decode and rendering traces. This added browser-observable boundaries for cancellation, failure and restoration. The native IME, system Back, tactile response and hardware frame presentation continue to need separate evidence.
