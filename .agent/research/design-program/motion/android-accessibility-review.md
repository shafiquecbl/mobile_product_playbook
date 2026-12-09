# Physical Android accessibility and predictive back

## Scope and device

Local release APKs on Samsung SM-G998B, Android 15 (API 35), 1080 × 2400. The baseline gallery APK was version 0.1.0+1, SHA-256 `e47cc437486d924245a2403278be5d407581d076879fbc17081823c8a83bfca9`. The predictive-back candidate installed successfully over it. The installed base APK's SHA-256 matched the built file, `9a15bdd2b40cec1a7cebb32f8c040152e2e7bde4ceb46d81085e43c499aee3d8`. The observations below were made on 5 December 2026. They cover a local prototype on this device.

## System predictive back

Android gestural navigation was active (navigation mode 2), Android back animation was enabled, and System UI was monitoring the right edge. Each trial started at the right edge, advanced into the screen, held while a frame was captured, then reversed direction and released. A second right-edge swipe committed the return. The earlier gallery test in three-button mode exercised a separate application gesture.

| Candidate and route | Observations |
|---|---|
| Baseline, Screen transitions → Card expand → The headland | Cancellation retained detail, and commit returned to the visited card. The held frame showed the system chevron on static detail. Samsung reported `mAnimationCallback=false` for both trials and `triggerBack=false/true`. This build failed the interactive progress check. [Held frame](samsung-review/qa-predictive-drag-small.png) |
| Updated gallery, same route and card | The destination list and shrinking card were visible before release. Reversal restored full detail. Commit landed on the original card with its visited marker. The OS reported `mAnimationCallback=true` for both gestures and recorded cancellation and commitment separately. [Before](samsung-review/v2-card-before-small.png) · [Held](samsung-review/v2-card-held-small.png) · [Canceled](samsung-review/v2-card-cancel-small.png) · [Committed](samsung-review/v2-card-commit-small.png) · [OS log](samsung-review/v2-card-system.log) |
| Updated gallery, Fieldwork → Trail guides → Headland loop | Held gesture revealed the Weekend walks list under the transforming detail. Reversal restored Headland loop and Add to my trip. Commit returned to the original list. Android logged an animation callback and both outcomes. [Held](samsung-review/v2-field-held-small.png) · [Committed](samsung-review/v2-field-commit-small.png) · [OS log](samsung-review/v2-field-system.log) |

## Samsung TalkBack

Samsung TalkBack 15.1.02.0 bound with touch exploration and double-tap handling enabled. Android's temporary uinput touchscreen delivered sequential one-finger swipes and double taps to the real reader. Ordinary ADB touchscreen injection bypassed TalkBack on this device and was used only for setup. Blue focus outlines and TalkBack's own **Display speech output** captions provide the utterance evidence. Acoustic playback, pronunciation and speaker volume were not independently recorded. [Android uinput reference](https://android.googlesource.com/platform/frameworks/base/+/refs/heads/main/cmds/uinput/README.md)

| Baseline fixture | Actions and observed results |
|---|---|
| Carousel workshop | Sequential focus reached the route title, theme button, layout choices, instructions, individually named thumbnails, active caption and named Previous/Next buttons. Double-tapping Postcard deck selected that layout. From Evening hills (3 of 3), double-tapping Next wrapped to Coastal path (1 of 3), retained focus on Next and displayed the same TalkBack utterance as the updated caption. Backward traversal reached the new caption. [Previous control](samsung-review/tb-ct10-small.png) · [Wrap announcement](samsung-review/tb-wrap-confirm-small.png) |
| Task sheet | Forward traversal reached the title, setting, soundwalk details, ready count, Packing list, Expand task panel, and individual checkboxes. The reader identified the first row as unchecked and named Pack the field recorder. Double-tapping checked it and produced “checked”. The handle announced its current action and role. Collapsing and reopening through the focused handle preserved the checked row and the collapsed count read 1 of 4 ready. [Expand action](samsung-review/tb-pt7-small.png) · [Checked announcement](samsung-review/tb-task-act0-small.png) · [Collapse action](samsung-review/tb-panel-target-small.png) · [Selection retained](samsung-review/tb-panel-collapsed-checked-small.png) |

### Updated candidate · Offline trail pack

From the ordinary gallery route, sequential swipes reached the pack heading, expand control, file-size hint, each checkbox, failure switch and save action. The shimmer had one actionable reader stop, “Show file sizes”. Activating it revealed the three sizes and changed the same control to Hide file sizes. With Walking map and Trail guide selected (16 MB), the reader activated Fail next save, Save pack, then Retry save. The action kept its focus throughout the local failure and recovery. Its speech-output captions progressed through “Saving pack…”, “Retry save”, “Saving pack…” and “Pack saved”. The disabled working and final states were visible. [Hint](samsung-review/tb-ft6-small.png) · [File sizes](samsung-review/tb-show-sizes-small.png) · [Working](samsung-review/tb-save-early-small.png) · [Retry](samsung-review/tb-save-error2-small.png) · [Success](samsung-review/tb-retry-success2-small.png)

After testing, Display speech output was switched off and verified visually. The secure settings returned to an empty enabled service list, accessibility off and navigation mode 0. The three-button overlay was active, the gestural overlay inactive and the back-animation setting restored to 0. The first-run TalkBack tutorial was dismissed during setup. Its device-managed onboarding history was not reset. The phone permission prompt was dismissed without granting access. The updated gallery remained installed.

## Hardware pacing coverage

ADB listed two authorized transports. Both returned the same hardware serial and model. Wireless service discovery showed that same handset. The unauthorized legacy TCP transport pointed to the same IP. The accessible physical inventory therefore provided one Samsung with a universal2100_r platform and 10,829,472 kB reported RAM. The [existing Samsung frame samples](reuse-proposal.md#physical-android-review--5-december-2026) apply to it alone. Lower-end hardware pacing remains open. The next physical-device run requires a distinct representative lower-end Android and the same warm card return, carousel loop and panel collapse, with presentation timestamps and refresh interval recorded.

The owner confirmed a lower-end handset is currently unavailable. Resume this hardware-only check when one can be connected.
