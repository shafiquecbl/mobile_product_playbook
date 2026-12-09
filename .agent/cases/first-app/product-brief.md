# Math Solver AI | Product brief

Android 1.0.0 (build 1) · Independent discovery · 27 November 2026

**Working hook.** When a learner gets stuck on a homework question, they can photograph or type the problem and get an explanation of how to solve it. Home leads with “Scan a problem,” and onboarding promises “Every step, explained.” This describes the product's promise. In the reviewed build, we reached question submission by typing an equation and by importing and cropping its image. The backend outage prevented us from evaluating the explanation. [Home](evidence/2026-11-25/return_home.png) · [Image submission](evidence/2026-11-25/photo_submit.png) · [Typed submission outcome](evidence/2026-11-27/comparison/math-end.png)

**Likely audience and occasion.** The clearest use case is a learner who already has a specific question and wants to understand the next step. The scan shortcut and language about getting stuck support that interpretation. The six subjects on Home and the study tools suggest a broader homework companion. The owner's target age, curriculum, and original positioning remain unknown.

| Feature | Role in the learning task | What the walkthrough established |
|---|---|---|
| Solver | Work through the question in front of the learner. | The typed editor and image crop both led to question checking. The Solve action displayed a one-credit cost. |
| Tutor | Ask about a concept or check an answer. | “Explain a concept” opened a prompt. The fractions question persisted in History after the reply failed. |
| Flashcards and Quiz Me | Revisit a topic through revision or practice. | We selected a topic and changed its output format. Generated study content remains unverified. |
| Calculator | Check arithmetic or units during a problem. | It returned 5 for 2 + 3 and converted 150 cm to 1.5 m during the outage. “Show steps” opened the solver flow. |

**What would demonstrate the hook?** For the recorded equation 2x + 3 = 11, check whether the working build returns x = 4, shows a valid sequence of operations, and explains why the same value is subtracted from both sides. Photomath exposed the answer, the sequence, and an expandable first step on this task. That gives us a comparison point for explanation depth. Math Solver AI's strongest distinguishing benefit remains an open question. [Matched walkthrough and feature evidence](case.md)

## Visual direction for worked examples

28 November 2026. The developer prefers treatment C for Math Solver AI’s worked-example graphs. The fine drafting grid and warm accent at the roots are the two details that make it feel more premium to them. Use C as the starting point for the next graph specimen. Keep the numerical root labels visible alongside the accent. The product owner’s preference is still unknown. [Compared treatments A, B and C](../../research/fixtures/asset-direction/worked-example.png)

29 November 2026. The developer approved the warm ivory, dark forest actions, serif math and treatment C for the [first-release browser prototype](interaction-prototype.html). Approval covers the visual direction and the interaction demonstration. Final production screens, native controls and service-backed states require a separate design pass.

## Visual taste clarification · 30 November 2026

The developer identifies the common iOS-like premium finish across Mahsa’s redesigns as the primary taste reference. The three education projects below are visual references. Their feature sets, characters, specific colors and audience are separate design choices. The recent evergreen launcher and glass torus have no stakeholder approval. The preference for an accented fine grid remains specific to worked graphs.

| Reference | Inspection and design implication |
|---|---|
| [Mahsa redesign comparison](../../research/03-04-mahsa-redesigns.md) | In the Maps example a place photo leads and the practical details and Directions control sit together. In Gmail, relevant photos or delivery dates sit beside their own messages. Give Math Solver's imagery a similarly specific purpose. |
| [Brainly redesign, author’s project](https://dribbble.com/shots/27591331-Brainly-Mobile-App-Redesign-AI-Study-Assistant-UI-UX) | Author describes a minimal, soft-color study dashboard. The full project screens were unavailable for visual inspection in this pass. |
| [SmartLearn, actual case-study artwork](https://www.behance.net/gallery/239183225/SmartLearn-AI-Education-App-UIUX-case-study/modules/1376930659) | The compact header, illustrated learning buddy, nested current lesson and topic-colored cards form a recognizable family. The surrounding blue poster is outside the app screen. |
| [Smart Learn, actual case-study artwork](https://www.behance.net/gallery/243824605/Smart-Learn-AI-Education-Mobile-App-UI-UX-Design/modules/1407184371) | The composer combines camera, voice and text. The library has a tactile stack of books; orange repeats on the send, library and navigation actions. The neutral room is presentation staging. |

Open taste question: how much personality should the main solver carry through a companion character versus illustrations of the worksheet and math itself? Calibrate on one Home composition before extending to other destinations.

The developer rejected the indigo companion/workspace pair as basic and Material-like. Their supplied three-screen Study Buddy image is the closest visual reference for Home, specifically the center screen. The [new Home comparison](app-design/ios-home/companion-and-workspace.png) uses its light two-tone question, compact input cluster, restrained lime feature surface and floating navigation. The image proposes two feature treatments. User preference for either and exact colors remain open.

The developer confirmed that the reference-led pair captures the desired iOS feel and requested an original Math Solver AI Home. The [Scratchpad proposal](app-design/ios-home/scratchpad-home-reviewed.png) groups writing, scanning and gallery in the input surface, and uses saved equations as notebook previews. This is a returning-user Home concept awaiting feedback. Approval of the reference-led feel does not imply approval of this composition.

**Approved Home reference · 30 November 2026.** The developer explicitly selected the [attached lime iOS Home pair](app-design/ios-home/companion-and-workspace.png) for continued Home work. Use the original “Type a question” pill with separate circular camera and gallery controls. The integrated-input edit and Scratchpad are historical studies. Both featured cards are approved variants of the same Home slot. Display one at a time: **Study companion → Ask Tutor** opens Tutor, and **Scan a worksheet → Open camera** starts capture. The product owner can select the active variant later. A build setting or backend configuration can select the complete card, including its artwork, copy and action. The initial selection and implementation mechanism remain open.

**Card surfaces.** Compare ordinary content cards and choice rows directly against the tool tiles and Recent row in the approved Home image at the same phone width. Separate surfaces with fill, spacing and a subtle neutral outline where needed. Keep any visible edge shadow as faint as Home.
