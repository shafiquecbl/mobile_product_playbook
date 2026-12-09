# Fieldcopy transfer study

[Open the interactive prototype](index.html) · [Phone capture](phone-preview.png)

The same recording, destination, state machine and layout run in both modes. Choose **Baseline** to see immediate progress and state changes. Choose **Refined** to see the copied-byte meter interpolate, the action compress on press and the new state label settle into its fixed position. Either mode can be selected during a transfer. The recording and destination remain visible throughout.

**Try it.** Choose Copy recording, interrupt it, then resume. The counter resumes from the actual retained byte offset. Cancel during copying and the partial destination is discarded. Start again to copy from zero. The simulator generates a small valid WAV and copies its bytes into a second memory buffer in paced chunks. The destination disappears when the page closes.

| Observation in the references | Original implementation choice and reason |
|---|---|
| The quiz card moves as an item inside a stationary shell. During the transition two neighboring item actions are visible. [Quiz close reading](../../dribbble-motion-study.md#three-transitions-inspected-at-10-samples-per-second) | Keep a single primary action at a stable location. Recording artwork, destination and action retain their positions during changing transfer states. The button has one accessible action at a time. |
| On the time-setting screen a dimmed device panel preserves context as a precise control arrives. The expense example introduces its success panel, mark and label in sequence. [Schedule and expense close readings](../../dribbble-motion-study.md#three-transitions-inspected-at-10-samples-per-second) | A short transfer can confirm completion in place. The title, meter and action change together on completion. Teal marks ordinary operation, an amber dot and explicit message indicate interruption, and the status region announces the named transition once. |
| Seekprotocol pairs an expressive updating object with a progress bar. The streaming example replaces a percentage with a labeled confirmation. [Motion evidence](../../dribbble-motion-study.md) | The original waveform is computed from the recording. A separate byte meter gives determinate progress. Completion occurs after all bytes are written. Final text and percent remain useful with motion disabled. |

The 95 ms press response, 110 ms meter interpolation and 145 ms state-label transition are proposed prototype timings. They were chosen for this example. Easing and durations of the original Dribbble shots were not measured. The page respects the system reduced-motion preference and provides an additional local toggle.

**Verification.** Chromium at 390 × 844 CSS pixels exercised starting, interruption, cancellation, restarting, resuming, switching modes mid-transfer and exact byte equality at completion. The primary action kept the same vertical position. The same sequence ran with the browser reduced-motion preference enabled. This establishes browser behavior. Native Flutter rendering, haptics, screen-reader speech and real hardware transfer performance require separate trials.

## Leaving and returning during copy

Choose **Copy recording**, navigate to another page in the same tab, then return with Back. A page kept in Chromium's back/forward cache restores its memory buffers. The page pauses the interval at departure, leaves the exact byte counter visible and offers **Resume transfer**. A full reload starts a new local session.

In Chrome 158.0.8127.89 at 390 × 844, navigation produced trusted pagehide, hidden visibility and freeze events. Back produced resume, visible visibility and a persisted pageshow. A repeat on Chrome 158.0.8127.108 also passed. The buffer held at 32,768 bytes through return and an additional 360 ms. Resume completed all 384,044 bytes, each equal to the source. After a full reload, zero bytes remained. The test uses the browser's actual history cache and a loopback server that serves the three specimen files. Native background services, storage and process reconstruction require an implementation on the target OS. [Reproduction script](replay-lifecycle.cjs) · [Chrome page lifecycle](https://developer.chrome.com/docs/web-platform/page-lifecycle-api)
