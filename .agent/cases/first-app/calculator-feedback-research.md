# Calculator touch and sound feedback

2 December 2026 · Decision and implementation for a handset trial.

## Why the keys feel quiet

The current calculator uses a FilledButton with a tap handler. AppPressFeedback animates the press and cancels its scale on pointer cancellation. Before this change the keypad had no explicit key haptic or alternate long-press command. The equation editor separately handles a long press to select content. Flutter's default tap feedback on Android requests a system click; the iOS path in Feedback.forTap emits no click. A recognized long press follows a different path. Removing the pressed overlay changes paint, not the system's feedback preferences. The Samsung SM-G998B reported both Android settings **sound_effects_enabled = 0** and **haptic_feedback_enabled = 0**. These are read-only observations from this session. They explain why a system click can be silent; they do not measure what the motor or speaker delivered on an earlier tap. [Flutter tap feedback](https://api.flutter.dev/flutter/widgets/Feedback/forTap.html) · [Flutter long-press feedback](https://api.flutter.dev/flutter/widgets/Feedback/forLongPress.html)

## Proposed behavior

| Interaction | Response for the trial |
|---|---|
| Commit a digit, operator or delete | Keep the immediate press animation. Try one short platform key tick at commit. Issue no feedback for a disabled key, drag-off or cancellation. Compare a rapid ten-digit entry with and without the tick. |
| SHIFT, HYP or DEG/RAD | One selection tick when the state changes. The highlight or visible label still communicates the new state. Do not combine a key tick and a selection tick for the same command. |
| Hold an ordinary digit | It has one tap action. Keep its pressed state until release. A held digit must not signal that a second action has occurred. If a distinct hold action is later added, acknowledge it once when recognized, then suppress the ordinary tap. Avoid buzzing on every auto-repeat. |
| Audible click | On Android, retain the system click when the user's touch-sound setting permits it. Avoid overlaying a second audio file. For iOS, start with visual and tactile feedback. An optional calculator sound can be evaluated separately; use the silent-switch-respecting audio policy and default any custom sound off. No success or error should depend on hearing it. |

Android recommends predefined interaction feedback that respects the device settings. View.performHapticFeedback is the relevant Android path; it requires no vibration permission. Apple recommends a consistent meaning for each tactile cue and matching it to the event. Flutter provides selectionClick for discrete changes. Keep platform effects in the UI interaction layer, invoked once per accepted interaction. Neither the arithmetic engine nor the shared pointer-down animation knows if that action committed. [Android event haptics](https://developer.android.com/develop/ui/views/haptics/haptic-feedback) · [Android haptic design principles](https://developer.android.com/develop/ui/views/haptics/haptics-principles) · [Apple haptics](https://developer.apple.com/design/human-interface-guidelines/playing-haptics) · [Apple audio](https://developer.apple.com/design/human-interface-guidelines/playing-audio) · [Flutter selectionClick](https://api.flutter.dev/flutter/services/HapticFeedback/selectionClick.html)

**Acceptance before adoption.** Compare on physical Samsung and iPhone with platform touch feedback enabled and disabled, Android touch sounds off/on, and iPhone silent mode. Try rapid typing, modifier changes, a cancelled press and a held digit. A tester should feel a single timely cue when permitted and see the action when muted. Emulator and widget checks can verify dispatch counts; tactile strength and sound require the handset trial.

## Implementation check · 2 December 2026

Calculator keys now dispatch a light impact on commit. SHIFT, HYP and DEG/RAD dispatch selection feedback. A widget test intercepted platform events for digit, modifier and cancelled presses. The Samsung release includes the change; the device's touch haptics setting was off. Physical feel and strength with vibration enabled remain a handset review.

### Samsung follow-up · 2 December 2026

The owner reported feeling no calculator vibration. A second read on SM-G998B returned Android system touch feedback off (`haptic_feedback_enabled=0`), with `VIB_FEEDBACK_MAGNITUDE=2`. No phone settings were changed. To distinguish disabled system feedback from an app or device issue, enable Touch interactions under Settings → Sounds and vibration → System vibration, then compare a Calculator digit and SHIFT with a system touch interaction. If system touches vibrate and both Calculator events are still silent, reopen the Android feedback mapping on this release. [Samsung system vibration settings](https://www.samsung.com/ca/support/mobile-devices/sounds-vibrations-and-notifications-on-your-samsung-galaxy-devices/)
