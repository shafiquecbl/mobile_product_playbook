# Math Solver AI · Screen approval checklist

**Case paused · 3 December 2026.** Screen approvals stand as recorded. The active work has moved to the [reusable mobile design program](../../research/design-program/README.md).

The [approved Home](app-design/ios-home/companion-and-workspace.png) is the visual reference for every new screen. Both Home cards are final variants. The [screen and state map](screen-state-map.md) defines product scope. Earlier galleries are exploration.

## Review rule

1. Select only the first unapproved screen in the queue. Link its entry route, one primary task and the state being shown.
2. Generate one screen with ImageGen using the approved Home as a visual reference. Inspect the output for copy, math, reachable controls and viewport fit.
3. Show that screen to the developer. A revision stays in the same row. Explicit approval closes that row and unlocks the next.
4. Keep the wider-app backlog after the core journey. Review system-owned surfaces in context. Ads and disabled remote events (L12) need confirmed scope before adding a screen.

## Core solving

| Order | Screen | Map | Status | Review check |
|---|---|---|---|---|
| 01 | [Home](app-design/ios-home/companion-and-workspace.png) | S01 | Approved | Keep both featured-card options in one configurable slot. Type, camera and gallery remain separate. |
| 02 | [Equation Editor](app-design/approval/02-equation-editor-phone.png) | S02 | Approved | Type a question with the keyboard open. Keep the editable equation, symbol shortcuts and Solve visible. |
| 03 | [Answer](app-design/approval/03-answer-phone.png) | S09 | Approved | Show the submitted equation, every root and the first explained step. |
| 04 | [Expanded solution steps](app-design/approval/04-expanded-solution-steps-phone.png) | S09 | Approved | Reveal the next transformation and its reason without losing the original problem. |
| 05 | [Camera access recovery](app-design/approval/05-camera-access-recovery-phone.png) | S03 | Approved | After denial, keep typing and gallery available; the Android permission sheet is system-owned. |
| 06 | [Camera viewfinder](app-design/approval/06-camera-viewfinder-phone.png) | S04 | Approved | Frame one legible worksheet and capture it. |
| 07 | [Photo confirmation](app-design/approval/07-photo-confirmation-phone.png) | S04 | Approved | Inspect the captured image and choose Retake or Use photo. |
| 08 | [Gallery selection](app-design/approval/08-gallery-selection-phone.png) | S05 | Approved | Review entry to and cancellation from the native picker; keep the prior draft. |
| 09 | [Crop](app-design/approval/09-crop.png) | S06 | Approved | Adjust or accept the frame around one equation. |
| 10 | [Check equation](app-design/approval/10-check-equation.png) | S07 | Approved | Compare source and recognized text, correct a sign, and handle unreadable input. |
| 11 | [Solving](app-design/approval/11-solving.png) | S08 | Approved | Show pending status and allow a return to the submitted revision. |
| 12 | [Connection failure](app-design/approval/12-connection-failure.png) | S10 | Approved | Retain the equation and offer Retry or Edit. |
| 13 | [Unsupported equation](app-design/approval/13-unsupported-equation.png) | S11 | Approved | Explain the scope and allow correction. |

## Wider app

| Order | Screen | Map | Status | Review check |
|---|---|---|---|---|
| 14 | [Welcome](app-design/approval/14-welcome.png) | L01 | Approved | First launch: Get started opens subject selection. Skip opens Home. Returning learners go directly to Home. |
| 15 | [Subject selection](app-design/approval/15-subject-selection.png) | L01–02 | Approved | Welcome → Get started. Math is shown after selection. Continue applies the subject preferences and opens Home. Skip opens Home without applying the selection. |
| 16 | [Tutor](app-design/approval/16-tutor.png) | L03 | Approved | Home → Ask Tutor. Compare equivalent fractions in a sample reply. Retry the failed follow-up in place while the earlier exchange and composer stay visible. |
| 17 | [Study tools directory](app-design/approval/17-study-tools-directory-type.png) | L04 | Approved | Home → Tools. Browse horizontal cards showing a sample action or result for each tool. See all opens that category. Practice shows a partially visible third card. Search tools remains available across categories. |
| 18 | [Create study material](app-design/approval/18-create-study-material.png) | L05 | Approved | Tools → Flashcards. Topic selected, Quadratic equations entered, Flashcards ready to generate. Photo and Website are alternate sources. Switching to Summary retains the topic and exposes summary length. |
| 19 | [Flashcards](app-design/approval/19-flashcards.png) | L06 | Approved | Generate flashcards → first card in the sample Quadratic equations deck. Read the prompt, reveal the answer, or advance to the next card. Previous is disabled on the first card. |
| 20 | [Quiz Me](app-design/approval/20-quiz-me-home-surfaces.png) | L06 | Approved | Tools → Quiz Me. Question 1 of the sample Linear equations quiz shows 4 selected for 3x = 12. Check answer submits the choice for feedback. The preview shows selection before grading. |
| 21 | [Mock Test](app-design/approval/21-mock-test.png) | L06 | Approved | Tools → Mock Test → question review. Inspect the submitted answer, correctness and reasoning, then return to the test. |
| 22 | [Summary](app-design/approval/22-summary.png) | L06 | Approved | Create study material → Summary. Read the quadratic factoring example and both roots. Edit topic returns to the retained topic. |
| 23 | [Writing helper](app-design/approval/23-writing-helper.png) | L06 | Approved | Tools → Writing helper. Edit the sample definition with the keyboard open. Review draft remains visible above the keyboard. |
| 24 | [Calculator](app-design/approval/24-calculator.png) | L07 | Approved | Tools → Calculator. Scientific mode shows 2 + 3 evaluated to 5. Show steps opens the explanation flow. History opens previous calculations. |
| 25 | [Calculator history](app-design/approval/25-calculator-history.png) | L07 | Approved | Calculator → History. Browse example calculations by day and select an entry to restore its expression in Calculator. |
| 26 | [Converter](app-design/approval/26-converter.png) | L08 | Approved | Tools → Converter. Compare 150 cm with 1.5 m. Select source and destination units or use Swap units to reverse the direction. |
| 27 | [Profile](app-design/approval/27-profile.png) | L09–11 | Approved | Profile tab → History or Saved. Inspect the current language and appearance, or open Credits and Pro. |
| 28 | [Activity history](app-design/approval/28-activity-history.png) | L09 | Approved | Profile → History. Reopen the sample algebra solution or resume the Tutor conversation with an unsent follow-up. |
| 29 | Saved · [Empty](app-design/approval/29-saved-empty.png) / [Populated](app-design/approval/29-saved-populated.png) | L09 | Approved | Profile → Saved. Read bookmark guidance before the first save. Reopen a saved solution from its row and return with Saved selected. |
| 30 | Language · [Selection](app-design/approval/30-language-selection.png) / [Applied RTL](app-design/approval/30-language-applied-rtl.png) | L10 | Approved | Search by native or localized language name. Selecting a row stages the change. Apply language commits it and keeps the current page. Back before applying discards the change. Verify the mirrored controls and current-language label after applying Arabic. |
| 31 | [Appearance](app-design/approval/31-appearance.png) | L10 | Approved | Profile → Appearance. Compare System, Light and Dark using an equation preview. Dark is selected for preview. Apply appearance confirms the choice. |
| 32 | [Credits](app-design/approval/32-credits.png) | L11 | Approved | Profile → Credits. The balance sheet shows the unavailable state with Retry, View Pro and close actions. |
| 33 | [Pro and restore](app-design/approval/33-pro-and-restore.png) | L11 | Approved | Plans unavailable: retry plan loading or choose Restore purchases independently. Live prices and restoration outcomes require store verification. |

