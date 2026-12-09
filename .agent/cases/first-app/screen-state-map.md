# Math Solver AI · Screen and state map

This is a map of the whole **known** product, with the rebuild’s first release marked. Evidence comes from the Android 1.0.0 (1) walkthrough on a Samsung SM-G998B, the [reference observations](case.md), [device evidence](discovery-closeout.md), [first-release scope](first-release-scope.md), and the [existing clickable prototype](interaction-prototype.html). The image boards propose a new interface. No APK, service inventory or working reference solver was available for this map.

**R1** = first working release. **Later** = full-app design direction outside R1. **Unknown** = needs the owner, enabled build or service. “Observed” describes the reference build. “Proposed” describes a rebuild decision. Healthy results drawn on the boards are example content.

## Routes at a glance

```mermaid
flowchart TD
  Launch["Launch"] --> Home["R1 · Home"]
  Launch -. later first use .-> Welcome["Welcome / language / interests"]
  Welcome --> Home
  Home --> Type["Type an equation"]
  Home --> Camera["Camera permission / capture / retake"]
  Home --> Gallery["Gallery picker"]
  Camera --> Crop["Crop"]
  Gallery --> Crop
  Crop --> Review["Source + editable expression"]
  Type --> Pending["Solve pending"]
  Review --> Pending
  Pending --> Answer["Answer + first explanation"]
  Answer --> Steps["More steps / edit / new"]
  Pending --> Recover["Offline / unsupported / edit or retry"]
  Recover --> Type
  Recover --> Pending
  Home -. later .-> Tutor["Tutor / conversation"]
  Home -. later .-> Tools["Tools / sources / study formats"]
  Home -. later .-> Profile["Profile / history / saved / preferences"]
  Tools --> Utility["Calculator / history / converter"]
  Tools --> Credits["Credits / Pro / restore"]
  Profile --> Credits
```

## First-release screens and transitions

The first milestone is one algebra question through a correct explained result. Home exposes all three input routes. It does not require onboarding, a camera grant, credit purchase or access to a second subject. The supported product scope is single-variable linear equations and factorable monic quadratics with integer roots. The browser prototype exercises known examples only.

| ID · R1 destination | Reference evidence | Proposed entry, states, action and return |
|---|---|---|
| S01 · Home | Returning Home and scanner-led subject entry observed. | Cold start → direct choices for Type, Camera and Gallery. During a visit with an existing draft, Resume returns to its editor and source. Explicit New starts from blank. Persistence across app restart remains undecided. |
| S02 · Typed editor | Type, built-in example, keyboard and math keypad observed. Both keyboards together obscured the field on the tested device. | Home → empty → example or typed draft → valid nonblank input enables Solve. Keep the active line visible when switching keypad or dismissing the keyboard. Back → Home with same-visit draft. |
| S03 · Camera access | Deny and one-time grant observed; denial could prompt again. | Request OS permission only after Take a photo. Granted → live camera. Denied/revoked → manual entry or Gallery; Back → Home. Never require camera access to type. |
| S04 · Capture and review photo | Live shutter, preview and Retake observed with a blank frame. | Capture → frozen frame → Retake or use photo → crop. Camera unavailable → offer Gallery/Type. System permission UI and device shutter remain native checks. |
| S05 · Gallery picker | Importing a prepared worksheet was observed. | Home or denied-camera recovery → OS picker. Selected → crop. Cancel → prior context with its original draft **and origin**. Also check non-image/no usable selection. |
| S06 · Crop | Adjusted frame and submitted image observed. | Frame → adjust → confirm → review expression. Back → previous source. Re-entering crop on the same image retains manual correction. A replacement image starts a new review. |
| S07 · Check recognized equation | Reference checked the submitted image; healthy recognition unverified. Editable comparison is a rebuild proposal. | Original crop above editable text. Empty/unreadable → type from source or recapture. Verify a wrong sign, edit and submit. Back or adjust crop keeps the relevant draft. |
| S08 · Solve pending | “Reading your question” observed. | Freeze submitted revision. Pending → result, unsupported or connection failure. Back to edit cancels/supersedes display of an older response. Repeated taps must not duplicate a solve. |
| S09 · Answer and steps | Reference success absent during outage. Proposed result exercised with local worked content. | Show submitted equation, every root and first explained transformation. Expand for next step; Edit → submitted value; New → blank Home/editor. On worked quadratic graphs use the developer’s [C treatment](product-brief.md#visual-direction-for-worked-examples), with fine grid, accented intercepts and numeric labels. A linear explanation can stand on its own. |
| S10 · Connection failure | Offline, retained question and Retry observed. Reference “Open history” returned Home on this path. | Preserve original input/revision and source. Retry same question → pending; Edit → editor. Distinguish failed from still pending. Keep work accessible without a purchase or ad. |
| S11 · Unsupported input | Rebuild scope boundary; local prototype includes a fallback. | Preserve unsupported equation; identify supported families, offer Edit and New. A valid but unavailable fixture example must not be called mathematically invalid. |

**Acceptance walk.** Type the quadratic → both roots and first reason → expand → edit. Import the linear worksheet → crop → change the recognized minus to plus → submit → 4. Keeping minus produces 7. Camera → deny → Gallery → cancel → resume an existing typed quadratic with no photo crop. Retry the retained input after a failure. Reject a stale response after editing. The [QA record](qa-release.md) documents a real source-restoration defect in the original browser prototype and a tested correction in a separate fixture. Carry that correction into the polished build.

## Full-app destinations beyond the first release

| Area and release | Observed surface or entry | Full-app proposed states, exits and open evidence |
|---|---|---|
| L01 · First use · Later | Splash → launch test ad → language selection → onboarding for input, explanations, Tutor and tools → subject selection. Selecting Math enabled Continue. | Proposed optional welcome, language and subject preferences → Home. Returning user goes to Home. Original skip behavior and alternative subject flows unverified. No full-screen ad in R1. |
| L02 · Expanded Home · Later | Tabs Home / Tutor / Tools / Profile, scanner CTA, subject cards Math, Physics, Chemistry, Biology, English, History. Home also had Quiz Me, Flashcards, Writing helper, Calculator and See all. | Full navigation and subject shortcuts. Math routes into the R1 solve flow. Each other subject requires a defined task and supported result before implementation. History the subject differs from activity History. |
| L03 · Tutor · Later | Explain a concept → prefilled composer → sent fractions question → connection error/Retry. Reopened via History. | Starter, empty/typed composer, sending, response, follow-up, failed/retry and restored thread. Successful tutoring reply is a concept pending service verification. |
| L04 · Tools directory · Later | Directory with search, categories and tools. Searching “flash” returned Flashcards. Practice included Mock Test and Quiz Me. | Browse → query → matches/no matches/clear → selected setup. Home shortcuts lead to the same tool setup. Additional catalog entries and flags are unknown. |
| L05 · Study sources and generation · Later | Quiz Me offered typed topic, scanned notes/photos and website. Flashcards → topic → switch to Summary retained topic and exposed length options. One-credit label observed. | Select source → empty/ready input → configure format and length → generate/pending → output or recoverable failure. Keep source when switching compatible formats. Topic handling observed; file/URL validation, generated results, charging and save behavior unverified. |
| L06 · Study outputs · Later | Flashcards, Quiz Me, Mock Test, Summary and Writing helper entry labels observed. | Proposed Flashcards front/reveal/next/end; Quiz and Mock Test unanswered/answered/review; Summary generated/return to edit; Writing helper draft/revision. Each needs a validated output contract. The boards show flashcards, quiz review and a writing draft. Timing, grading and generated writing remain design hypotheses. |
| L07 · Calculator · Later | Scientific → enter 2 + 3 → 5. Calculator History listed calculation. Show steps → offline; Back restored calculation. | Blank, editing, evaluated, invalid operation, log empty/populated, restore expression. Show steps → solver pending/result/error → return to retained expression. Distinct from Profile history. |
| L08 · Converter · Later | Length conversion of 150 cm → 1.5 m worked during the outage. | Category → choose from/to units → numeric value → converted result; swap or clear. Invalid value has an inline correction. Full category coverage unknown. |
| L09 · Profile and activity · Later | Profile → History → failed Tutor thread → retry. Saved filter empty with bookmarking guidance. | History empty/populated → reopen item; Saved empty/populated → detail → back with filter retained. A successful solve-history entry and bookmark lifecycle require live confirmation. |
| L10 · Language, appearance and external actions · Later | English ↔ Arabic with mirrored Profile navigation. System → Dark → System. Profile includes Rate us, Share with friends, and header affordances. | Language and appearance selectors → apply → retain current location. External rate/share → system destination → cancel/return; destinations and header actions not exercised. Confirm theme persistence and math direction separately from RTL reading order. |
| L11 · Credits and Pro · Later / conditional | Get more → balance sheet (zero at observation), link to Pro. Pro offered Restore purchases and a price-loading failure/Retry. | Balance loading/known/unavailable; plans loading/available/unavailable; close/retry/restore. Purchase, cancellation, pending restore and entitlement states require store and ledger evidence. No invented price, term or confirmed entitlement. [Monetization decision](monetization.md) |
| L12 · Ads and remote events · Later / unknown | Test interstitial on launch; test inventory in content including Tools. Owner reported disabled backend features/events. | Ad loading, no fill, dismiss and return are later QA conditions, not additional R1 screens. Commercial placements require separate validation. There is no verified event catalog, admin route or consumer event screen to design from this evidence. |

## Review and implementation boundary

Use the [ImageGen board index](design-review/README.md) for the visual review. Boards are representative screen families. The map owns transitions, including states too granular for an artboard, such as a pending request or a dismissed picker. The developer approved the direction on 29 November. The [first-release prototype](interaction-prototype.html) applies it to the solve flow. The [baseline](evidence/2026-11-27/qa/interaction-baseline.html) preserves the earlier interaction for comparison.
