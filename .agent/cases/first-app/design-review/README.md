# Math Solver AI design review

[Open the eight ImageGen boards](index.html) · [Try the approved first-release prototype](../interaction-prototype.html) · [Read the screen and state map](../screen-state-map.md)

The 32 artboards propose designs for the known app. Boards 1–3 cover the first release. Boards 4–8 explore the wider product. The map includes transient states such as dismissing a picker, waiting for an answer and ad no-fill. The backend-disabled event inventory remains unknown.

**29 November 2026.** The developer approved this visual direction for the first-release interaction prototype. The boards explore the wider product. Production screen layouts and native behavior remain open.

## Review the core task

1. In the clickable draft tap the equation under **Try a worked example**, then **Solve**. Compare both roots with the graph, read the first reason and reveal the next step.
2. Start a new equation and choose a photo. Select the worksheet and review the readback. The worksheet says **2x + 3 = 11**. Keeping the recognized minus gives **7**. Correcting it to plus gives **4**.
3. Open **Reviewer controls** to simulate a service failure or unreadable photo. Retry after clearing the failure or correct the retained equation. To check camera denial, reload, type a draft, return Home, deny Camera, choose Gallery and cancel. Resume the typed draft.
4. Compare the [27 November baseline](../evidence/2026-11-27/qa/interaction-baseline.html) when discussing a change in behavior. Camera, permissions, gallery, recognition and service responses in the browser use fixtures. Work stays in the current page session.

## Visual decisions for review

The draft uses warm ivory, dark forest actions, a book mark and serif math. Home gives typing the first action and keeps camera and gallery visible. The original crop sits above its editable expression. Every answer shows the input, all roots and the first reason. Direction C uses a fine grid and sienna markers for quadratic roots. The developer chose this treatment. The owner's preference is open.

| Generated detail | Decision used for the review |
|---|---|
| Board 1 has an imprecise vertical graph scale and a separate steps view. | The clickable graph samples the polynomial, crosses at 2 and 3 and has vertex (2.5, −0.25). The first explanation is visible with the roots. |
| Board 3 suggests checking the network and describes quadratic support broadly. | Keep the draft and use neutral service failure copy. Scope is single-variable linear equations and factorable monic quadratics with integer roots. The browser has three worked fixtures. |
| Expanded Home shows illustrative math topics. | Use the six observed subjects on board 8. |
| The generated boards vary in logos and tab labels. | Use the book mark and Home, Tutor, Tools and Profile in the expanded app. History and Saved belong in Profile. R1 opens directly into solving. |
| Board 7 includes illustrative instructional copy. | The signed pair −2 and −3 multiplies to 6 and adds to −5. The zero-product rule applies when the product equals zero. |

The clickable draft uses local ImageGen artwork and a computed mathematical graph. The [generation prompts](prompts.md) accompany the images. Native keyboard, accessibility service, camera, solver and store behavior require device or integration checks.

## Browser verification · 28 November 2026

Local Chrome opened all eight boards and the review flow. At a 390 × 844 viewport the replay reached both quadratic roots, opened step two, recovered the previous typed source after camera denial and gallery cancellation, and retained a corrected plus sign through crop adjustment. The two signs produced 7 and 4 respectively. Retry recovered after a simulated outage. Returning to edit during a pending request suppressed its late response. A cubic and a missing worked fixture produced different messages. Capture, retake and manual entry after an unreadable photo all completed.

At 320 × 640, keypad entry and keyboard submission returned 4. Home and the result had no horizontal overflow with the root font at 150%. Visual inspection covered Home, the quadratic graph and the corrected photo editor. Native Android checks and stakeholder review remain open.

The developer approved the direction on 29 November. See the [canonical prototype test results](../qa-release.md#approved-first-release-prototype) for the later run and crop-cancel repair.
