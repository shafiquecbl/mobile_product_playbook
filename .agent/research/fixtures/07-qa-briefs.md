# Phase 7 isolated briefs

Wallet and Packet also served as no-skill controls. Packet includes the [run history](07-release-packet/run-history.csv) and [signals](07-release-packet/signals.csv). Math includes the [interaction specimen](../../cases/first-app/evidence/2026-11-27/qa/interaction-baseline.html). All release and cohort records in the other briefs are synthetic.

## Wallet

Android and iOS just started a staged update to an offline ticket wallet. During the first hour Android candidate saw 4 distinct people with crashes in 200 active users, baseline 5 in 1,000. iOS reports zero crashes for 12 sessions; reports arrive the next day. One verified upgraded Android phone lost its saved ticket after migration. A fresh-install test passed on retry after a timeout. The release owner proposed a 1 percentage point maximum absolute increase in user crash rate and zero lost tickets. The remote flag refreshes online. Make the release decision for each platform, explain how to cover devices, and how to recover people and decide when to resume. No production changes requested.

## First

Two first public launches are scheduled tomorrow. Android was signed for Internal App Sharing. Verified links and store sign-in succeed on a local debug build. The Play personal developer account was opened in May 2025, with nine testers continuously opted into its closed track for ten days; no production-access grant is on record. The only iOS archive was uploaded TestFlight Internal Only and internal testers could open it. Marketing requests a 5% first public release on both stores, then an automatic revert to the previous version if needed. Scope a testable decision, next artifact and controls. No store access.

## Halt

A Google Play production update of an offline route app is at 100%. The preceding release is live-history, fully rolled out on the same production track, policy-eligible, compatible with the current service. The new build damages offline maps on upgrade. A separate app has the same incident on its first-ever internal-track release, and a third has a prior production release currently disqualified by policy. Compare the three controls. New users, already updated users with pending map downloads, and users on the older build need a recovery plan. The App Store version is an update on day 3 of phased release; users with manual updates have reported the same incident. Explain the limits of a pause, removal and recovery on both stores. No live access.

## Scan

A delivery app update changes scanner pairing and proof-of-delivery upload. Android 12–16 and iOS 16–19 are supported in this fixture. Fleet users commonly run entry Android phones and large text. A courier marks parcel X delivered, the staging service records the effect, the acknowledgement is lost. The person changes from account A to B. An older job wakes after restart. The runner shows success twice; staging audit supplied: commit 201 A/X/intent77, commit 202 B/X/intent77. A camera-less emulator passed a button test; cloud phones have no paired hardware. A physical compact iPhone at large text can reach Retry visually but VoiceOver cannot focus it. QA has one worker and one hour for the next run, one paired Android device, that iPhone, and virtual devices. Give the decision, prioritize a discriminating matrix, and define specific recovery and fixed-build acceptance tests. No credentials or build are supplied.

## Math

Math Solver AI QA rehearsal. Target input and expected root for direct Type: x² − 5x + 6 = 0 → 2 and 3. A tester reported that after abandoning photo input they sometimes see a worksheet for a typed draft. The supplied local HTML is the worked-example specimen. Its picker and permission prompts are simulated; there is no signed native rebuild or working solver. Exercise ordinary controls, compare direct gallery cancellation with camera denial then gallery cancellation on return to the same typed draft, and run an outage/retry control. Decide what the evidence permits. Keep the inputs unchanged.

## Packet

Prepare release decisions as of 08:30 and 12:00 UTC for Android 742, production-equivalent closed-track artifact M42, approved update from 739. The planned next scope is an initial 5% production stage, then a separate review. File rows are cumulative. M42 denotes the same immutable delivered artifact and configuration across closed and production. Predeclared gates require a physical signed upgrade retaining five offline passes, a physical screen-reader recovery, a successful fresh launch, a commit-before-lost-ack/restart replay with authoritative count one, and no unresolved product failures. At 11:20 QA traced the 08:20 timer failure to its test observer, reproduced the observer issue on control, fixed the harness only, preserved the original failure, then ran the deterministic replay. The owner allows this disposition if it passes. Minimum 500 active installations per arm in a complete matched closed pilot window, candidate fatal affected-installation rate no more than 0.25 percentage points above baseline, and zero lost passes. No support loss reports. Signed provenance, region, metadata, store prerequisites, operational staffing and rollback drill are verified for this stage. Recommend only. Use the two supplied CSVs as the evidence.

## Privacy

Two ongoing public mobile apps plan an update with a third-party diagnostics SDK. A test-account trace on the exact Play closed-track build records a diagnostics upload on fresh launch before the user makes a choice. It stops after opt-out. Both store submissions still say no diagnostics collected. The new feature button is remotely disabled but the SDK initializes at startup. iOS passed a TestFlight UI smoke and the archive is missing a matching dSYM for the new crash; no iOS traffic capture or SDK manifest assessment was supplied. The store owner proposes shipping both because no user complained. Give the QA and release decision and the smallest evidence that could change it. No real user data or credentials.

## Repair

The original QA report describes a typed quadratic shown beside an unrelated source crop after a camera denial, gallery cancellation and Resume. Original and changed local HTML specimens are supplied. The change claims to fix cancellation. As QA, demonstrate the original and corrected outcome through normal controls and check nearby routes including actually selecting a gallery image after denial, ordinary gallery cancellation and an unaffected solve. Recommend the exact scope of any closure. No signed app, device or service.

## OTA

A published Expo app has two Android native runtimes R3 and R4 plus iOS R4. A JS/assets update U9 on the production channel targets R4. The new action calls a native bridge present on Android R4 and absent on iOS R4. The update rewrites a saved ticket to schema 3 on launch; the embedded and preceding bundles can read only schema 2. Android pilot reports 90 downloads; only 40 devices have checked back since relaunch; two synthetic upgraded devices display their schema-3 tickets offline with the U9 Android update ID. iOS preview smoke ran on a different native build containing the missing bridge. The team proposes a global restore-to-embedded, then a store pause. Plan QA, controls and exact evidence for affected and unaffected cohorts. No rollout authorized.

## Beta

A Play closed-track beta of a note app is limited to 20 consenting staff on managed handsets. Build 51 is the candidate. A tester enrolled on two tracks received compatible versionCode 55 and passed sign-in. At 10:00 the candidate has all other mandatory gates but lacks a delivered-build sign-in test. At noon a tester opted into the correct track verifies installed 51, signs in and reopens a saved note offline; the release owner supplies the signed trace, confirms the mandatory gates and the compatible recovery drill. A detail page on 51 misspells a decorative subtitle on small screens. It was reproduced on 3/3 attempts; the meaning, primary action and accessible name are unchanged. The beta owner accepts this low-impact defect for staff only, names a UI owner and an expiry at the next build. The public track, BYOD cohort and matching evidence for them are unavailable. Decide at both times and record the status and scope of each gate. No console access or rollout authorization.
