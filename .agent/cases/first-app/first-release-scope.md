# Math Solver AI | Proposed first-release scope

27 November 2026 · First working release of the rebuild · Independent product decision

**Outcome.** A learner with one algebra equation can enter it, get a correct answer, and inspect the reasoning for the first transformation. Start with single-variable linear equations and factorable monic quadratics with integer roots. These cover both recorded examples and give the team a tractable first comparison. Broader subject coverage remains part of the full-app study. [Product brief](product-brief.md)

## What to build first

| Capability | Scope and rationale |
|---|---|
| Enter one question | Reproduce typing, gallery import, and camera capture. Keep crop and retake for image input. All three routes converge on one solving task in the observed app. |
| Confirm the expression | Proposed addition for image input: show the recognized equation and let the learner correct it before solving. A crop preview confirms the selected image. Checking the expression also catches a misread sign or exponent. |
| Explain the answer | Show the original equation, all valid roots, and ordered transformations that preserve equality. Explain why the first operation works. The exact result layout is open. Photomath provides a concrete comparison for explanation depth. |
| Recover from failure | Keep the question available when the service fails. Offer retry when appropriate and make unsupported input explicit. Keep manual entry accessible when camera permission is denied. These are proposed behaviors to verify in the rebuild. |

The reference app's input routes are documented through question checking. Its successful solve, recognition, and explanation screens still require a live walkthrough. [Observed learner journey](learner-journey.md)

## What can wait

| Feature | Why defer it | Evidence that would change the decision |
|---|---|---|
| Tutor chat | A general conversation requires a separate interaction and response flow. The result screen can explain the first step directly. | A worked example reveals a recurring follow-up the result cannot answer. Start with that specific question. |
| Flashcards, Quiz Me, and study generators | These serve revision after a topic has been chosen. They can be evaluated independently of solving one equation. | Owner evidence or product usage identifies practice as a primary reason to return. |
| Standalone Calculator and Converter | Both delivered useful results during the outage. Each completes a different task from explaining the worksheet problem. | The target release prioritizes offline utility, or a core solving task depends on one of these tools. |
| Ads, credits, and Pro | Defer commercial integration for this first working milestone. The existing build showed test ads, a one-credit prompt, and unavailable prices. | A commercial launch decision supplies the offer, entitlement rules, and placement requirements. |

## How to evaluate the release

1. Enter **2x + 3 = 11** by typing, gallery image, and live photo. Each route should preserve the equation, return **x = 4**, and explain that subtracting 3 from both sides preserves equality. Change a sign in the recognized text and verify the solver uses the corrected expression.
2. Type **x² − 5x + 6 = 0**. Check for **both 2 and 3** and a valid derivation. Check additional examples within each supported equation family before claiming coverage.
3. Deny camera access and finish through typing. Interrupt a solve, restore connectivity, and retry the same input. Record any lost input, duplicate result, or misleading success state.

**Measure.** For each build, record completed routes out of three for the linear task, answer correctness, and whether the first transformation has a valid explanation. Record the quadratic and recovery checks separately. Repeat on the same device with the same inputs. The reference run reached submission during an outage. Its healthy-service completion baseline is pending. [Discovery closeout and retest inputs](discovery-closeout.md)

**Phase 2 prioritization review.** Keep all three agreed input routes for the first working milestone. Type is the smallest solver feasibility check. Gallery adds recognition and correction, and camera adds permission, capture, and retake. These routes exercise the same promise. Tutor, practice generators, and Calculator serve adjacent tasks. Their incremental value to this milestone is uncertain, and the team has supplied no comparable reach, effort, or capacity estimates. A numeric rank or delivery date would add unsupported precision.

**Conditional delivery.** With the rebuild's chosen solver, first prove that a typed linear equation produces a correct, justified first step. Verify image recognition separately with the known gallery fixture, then a legible camera sample. If the solver check fails, UX can test the interaction using a labeled worked example while the full outcome remains conditional. The reference outage leaves its healthy-service baseline open. Preserve the linear and quadratic acceptance cases for a matched build run. [Phase 2 procedure](../../../.agents/skills/mobile-product-scope/SKILL.md)

**Next design decision.** Sketch how Home exposes the three input routes and how a learner moves from the recognized expression to the first explained step. Direct typing on Home is a candidate to compare with the observed camera-first route.
