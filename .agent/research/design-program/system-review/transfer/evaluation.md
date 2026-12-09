# Independent evaluation

Criteria recorded before the operator was dispatched. Inspect the screen, actual styles, accessibility tree and interactions. Each criterion requires its own observation.

1. The first read identifies the task, date or day context and available windows.
2. Choices have one mutually exclusive selection, determinable without color. Check both keyboard and pointer.
3. One visually dominant commit action has clear paired text/icon contrast. Page/card surfaces and type resemble the approved reference in both modes.
4. After failed submission, a selected non-default time remains intact, a retry succeeds, and repeated taps while pending cannot issue a second submission.
5. At narrow width and 200% type, options and the primary action remain readable and reachable.
6. Visible focus, a useful recovery announcement and reduced-motion feedback remain available.

## Observed result

All six branches passed in the browser specimen on this brief. The evaluator independently operated the HTML using Chrome, compared the light/dark screenshots with the operator's reference and replayed the failure with a different selection.

| Branch | What happened |
|---|---|
| Task | The task heading, today's pickup context and all three options were visible at 375 CSS px. |
| Selection | Clicked the second row, advanced to the third with Down Arrow, returned to the second with Up Arrow and tabbed to the primary action. Exactly one native radio stayed checked. Its dot and keyboard outline were visible. |
| Hierarchy | The page/card, secondary text and lime/ink action matched the supplied palette. One filled button followed a flat group of three options. Bundled Poppins loaded. Primary ink on fill measures 13.54:1 in both modes. |
| Failure and retry | Submitting the form twice while pending produced one failure rather than a second success. The middle time remained selected. Retry confirmed that specific time and moved focus to the success heading. |
| Reflow | At 320 CSS px and 200% text the option text measured 32 CSS px. Rows and action remained inside the viewport, each clickable area was at least 48 CSS px tall, the document had no horizontal scroll and the task completed. |
| Feedback | With reduced motion enabled, submitted, pending and failure feedback remained available. The status region contained pending and error messages; the retry action carried the error description. Voice output requires a separate native/assistive run. |

Transfer limits: one transactional screen selected by the evaluator, one fresh operator and one supplied reference. This checks reproduction of the specified family and recovery behavior. It establishes neither subjective owner approval of the specimen nor transfer to media-rich, multi-pane or motion-heavy flows.

[Board](board.png) · [Interactive specimen](index.html) · [Guide supplied to the operator](../usage-guide.md). Font URLs were adjusted when archiving to point at the same bundled Poppins files.

## Project handoff adoption trial · 4 December 2026

A fresh operator received an isolated copy of only the visual design skill, the [approved 4 dp frame](../../evidence/material-theme-review/radius-menu-light-dark.png) and a new brief: hand off an Android workshop-tool return-date extension that can fail. A second scenario supplied a verbal navy, square-corner direction. No evaluation notes or sibling skills were supplied.

The operator independently included the actual frame and bundled guide for the receiving engineer. It chose a single Request extension action, kept the selected date through failure and retry, and distinguished a received request from a confirmed new due date. It used the frame’s 4 dp setting ahead of the Original preset. For the alternate direction it retained the task and accessibility rules and called for the supplied artwork before assigning exact navy values. The receiver got a narrow-width and enlarged-text replay and explicit native checks. This was a text-only handoff trial. Both project skill directories passed the skill validator and their entry-point resource links resolved in isolation.

## Post-trial radio correction

Owner review found a visual detail the original transfer checks missed. The operator drew a 20 px CSS radio in the row text color. The archived specimen and its board now use the package's 26 px face, 1.5 px outline, 9 px center and distinct selected and idle colors for each mode. The correction was made after the blind trial and counts as a missed component detail in that trial. The Material package already defines the approved styling.
