# Phase 5 isolated inputs

Each brief was supplied separately. Figures and event traces outside the Math brief are synthetic.

## Language

Design a first monetization test for a mobile language-practice app for adult learners on Android and iOS. A session records pronunciation, returns corrections and lets the learner replay their mistakes. The team wants a full-screen ad immediately after recording, optional rewarded practice, and an annual Pro trial. Price and trial eligibility sometimes fail to load, and the team has no baseline. Give the product decision and a verification handoff. This is a paper brief only.

## Trail

A mobile app sells a one-time walking trail audio pack to occasional visitors. Management proposes a weekly auto-renewing subscription or a rewarded unlock. The ordinary walking route is free. In an illustrative 14-day pilot there are 100 eligible assigned users per arm. Control has $40 store proceeds after fees/refunds, $0 ad receipts, $10 variable delivery cost and 80 completed routes. Candidate has $44 store proceeds after fees/refunds, $8 ad receipts, $19 variable delivery cost and 72 completed routes. $5 of those $8 are pending network estimates. Sample size was chosen arbitrarily. Decide what to do, what is known and what to replay.

## Family

The Android listing for a drawing app targets children and adults. Its iOS version is in the Kids Category. A new install skips the age question. The previous owner configured an unknown mediation partner. The team wants an app-open ad on every return, an interstitial while saving a drawing, and a banner above the brush buttons on a narrow phone. A Pro plan promises an ad-free app. In a synthetic trace: device A requested a banner at launch before any age or privacy signals; on device B a paid account resumed from Manage, displayed a cached ad and then reported entitlement active. A proposed reward is a gift card. Decide each placement, what these traces establish and what to replay. No build or ad account is available.

## Billing

A museum offers a free saved itinerary, an optional pass for new digital curator talks every month and a mailed print. Product wants a global web checkout button for both. Only one EU storefront program may have been approved and nobody has supplied the agreement. The sample storefront catalog for a non-subscriber has EUR 48/year and a seven-day introductory trial when eligible; a second plan is unavailable. Records from separate sandbox accounts: one disabled renewal with 18 paid days remaining; one is in confirmed grace; a third is on Play account hold; one paid yesterday and received a verified revocation effective this morning; one is awaiting approval on restart; a new phone uses a different app login. Some returning people already own a permanent talk pack. Write the decision, offer copy in applicable states, and a verification handoff. No running app.

## Ledger

An iOS creator app sells purchased credits for generating portraits. Management wants every existing and new balance to disappear each month, including previously purchased credits and promotional or plan allowances. They have provided no entitlement from Apple. A paid person can also watch a video for one extra generation if the chosen plan terms allow it. Here is a synthetic ledger for account L and a different login M. L starts with 3 purchased units. Attempt P is reserved but the service times out, debits 1, a retry with the same P delivers one portrait and debits 1 again. L watches an ad R for +1, leaves the ad, signs out, M signs in, then earned(R,L) arrives twice. The client credits M +1 and the server credits L +1. L starts a second ad Q that fails to fill. An untouched promo allowance was shown separately. Reconcile the balances, grant recipients and decisions. Give the handoff and the checks for a recurring user who opens the app while tracking permission is denied.

## Math

Math Solver AI, existing Android install, backend offline. Typed solve shows a one-credit cost, then “No credit used” and no answer. Retrying returns the same error. Credits page displayed zero and one credit per solve/tool. Pro price failed to load. A cold returning launch showed a test interstitial. A Tools screen had a test ad and the owner of the device described roughly half the screen as ad; no measurement. First working milestone is a typed equation with an explained answer. No prices, audience declarations, unit costs, successful delivery or store test accounts supplied. Make the commercial decision for the milestone with exact conditions for reopening it.

## Placement

An adults-only crossword app has a paid ad-free tier and a verified free, returning Android account in an approved region. For the test fixtures the configured cap across full-screen units is one display per 30 minutes and no display before the second completed puzzle. Each numbered scenario starts with fresh state unless specified. (1) Two puzzles completed, result already read, user chooses Back to catalogue, interstitial ready before the transition. (2) Same as 1 but the next puzzle has already begun when inventory arrives. (3) An actual cold return with a 2-second loading screen, no recent impression, a 20-minute-old app-open creative ready; compare to a 5-hour-old creative or content already ready. (4) Right after 1 the user returns from clicking the ad while another advert has already preloaded. (5) A passive, clearly labeled gallery slot has reserved space in large text, with essential controls reachable, and sometimes no fill. (6) The team wants a two-ad draw for extra hints with unspecified outcomes and no disclosure. A regional test refresh errors with a prior valid request decision, two readiness callbacks arrive, then privacy is withdrawn. Design the rollout decision for each and identify the QA proof we can get from a sample ad unit versus our own. All events and placements are hypothetical.

## Forward and Back replay

An adult puzzle editor sells a standalone archive, with no free tier. A returning visitor who has chosen the free sample has finished three sample puzzles, read and saved their third result and now deliberately presses a forward action labeled “Explore a different collection”. The catalogue has not opened yet. A verified free-account, region and serving mode are eligible, the ready interstitial is fresh, there has been no full-screen impression for two hours and the test cap is one per 30 minutes. In a separate trace the same person uses the system Back gesture. A separate optional test promises three hint tokens for one video; a signed earned transaction is delivered twice after dismissal. Assume no pause on the first paid archive editing task. Compare these decisions, the ownership offer on first visit and the expected transaction counts. The team wants to test all options at once. No build.
