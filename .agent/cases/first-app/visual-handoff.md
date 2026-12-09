# Math Solver AI · Review the equation before solving

27 November 2026 · [Interactive HTML specimen](visual-specimen.html) · [390 px render](visual-review.png) · [Phase 3 interaction](ux-flow.md) · [Reference app editor](evidence/2026-11-27/comparison/math-type.png)

**Decision.** Put the worksheet line above the editable recognition result. In this fixture the single most important detail is the sign. A printed plus and an editable minus must both be easy to find before Solve. A field-first composition suits direct typing, where there is no original to compare. The screenshot of the current app establishes its editor and keyboard. It does not establish this proposed review screen. Whether learners catch the incorrect sign more often with this composition is open.

## Screen and system

A single column holds the heading, a ruled-paper crop, a crop adjustment disclosure, the labeled equation, helper or error, and Solve. The worksheet and typed expression use the same type size family with different styles. The field has a solid boundary. The solid action surface is reserved for Solve. There is no fixed footer. The column scrolls when a keyboard reduces available height.

| Role | Specimen values and behavior |
|---|---|
| Title / sample / answer | Installed ui-serif, Georgia, generic serif fallback. Title 2rem/1.15 semibold. Sample 2rem/1.4 italic or 2.5rem in closer crop. Answer 2rem/1.3. Inspect the +, − and = signs on the target device. |
| Field / body / labels | Field 1.5rem/1.4 regular serif with wrapping. Body system-ui/sans-serif 1rem/1.5. Labels and actions weight 650, helper .9375rem, errors semibold with specific recovery text. |
| Geometry | Column max 32rem, 16–32 CSS px side insets, 24 px after heading, 20 px between functional groups. Preview minimum height 112 px. Controls have a minimum 48 px height. Use vertical scrolling for longer content. |
| Native mapping proposed | Use scalable sp text and at least 48 × 48 dp hit areas for Android actions. Check actual font metrics before choosing final sp sizes, especially the minus sign. Verify real IME and system navigation insets. |

| Color role | Light | Dark |
|---|---|---|
| Page / main text / helper | #FAF8F3 / #25223A / #535164 | #1F1D29 / #F5F0FF / #CEC6D8 |
| Action and focus / on action | #493580 / #FFFFFF | #D9C5FF / #291844 |
| Field / boundary / error | #FFFFFF / #716C80 / #92252E | #302D3D / #A49CAE / #FFB5BA |
| Worksheet / ink / ruling | #F2EDDF / #383243 / #D8D1C2 | #36303A / #FFEDDA / #514850 |

## Assets and fallback

| Asset | Source and usage | Accessible treatment and fallback |
|---|---|---|
| Sample worksheet | Original HTML text and CSS ruling made for this fixture. The two crop choices change the scale of the line. | Descriptive image name. If the ruling fails, the equation remains real text. The native design needs the actual user-selected image and must distinguish recognized content from any independently available description of the source. |
| Typography | Installed platform faces. No font files are distributed. The suggested handwriting font has unknown origin. | Fall back to locally installed serif/sans faces. Verify symbols, spoken math and enlarged text with actual fonts on Android. |
| Crop disclosure | Native browser disclosure marker with a visible action and crop-mode label. No external icon. | The label remains available without the marker. Keyboard-operable choices also expose their current state. |
| Reference screenshot | Captured from the installed app during discovery. Used for research comparison only. | The specimen ships independently of its artwork, logo or screenshot. |

## Replay and evidence

Open the HTML locally. The fixtures for the two signs intentionally yield different answers. Change − to +, revisit the crop, solve, edit, submit an incomplete equation and correct it again.

| Condition | Expected | Actual and evidence |
|---|---|---|
| Correction and return | Keep the manually entered sign after changing crop. Solve the corrected expression and let Edit return to it. | Exercised in Chrome 158. The plus produced x = 4 and the first transformation; unchanged minus gave x = 7. Result heading received focus. Edit returned to the equation field. |
| Invalid then valid | Keep the invalid input, identify the missing term, restore a usable field. | Submitting “2x + = 11” focused the field, set its invalid state and associated its specific error and hint. Changing the value cleared the error and allowed another submission. |
| Compact, enlarged and reduced height | Preserve action reachability and avoid horizontal page scrolling. | Replayed at 390 × 740 light, 320 × 640 dark, 390 × 740 with root text doubled, and 360 × 360 reduced height. Long expression and result remained within page width. Main action and disclosure met the specimen's 48 × 48 CSS px minimum. Reduced height simulated limited space. |
| Contrast | Relevant normal text ≥4.5:1; visible component edges and focus ≥3:1. | Calculated light/dark pairs. Helper vs page 7.25/10.03; button text vs fill 9.98/10.23; error vs page 7.83/9.93; field border vs page 4.76/6.28; focus vs page 9.40/10.57. Worksheet ink against the darkest/lightest competing rule 8.10/7.68. |
| Crop accessibility | A keyboard user can identify the applied mode after the disclosure closes, reopen it and reverse the choice. | An independent operator found the initial implementation changed the image size while hiding which option was active. On replay at 320 × 560 CSS px, the closed summary named Full line → Closer crop → Full line and retained focus each time. When reopened, the two buttons exposed true/false → false/true → true/false in Chrome’s accessibility tree. The edited equation survived all three selections. |
| Android and product outcome | TalkBack should speak the expression and control states meaningfully. The real keyboard should allow correction and submission at large font sizes. | Unverified. Android QA owns the same-sign replay on a native build, including Switch Access. The prototype uses local known answers. Recognition accuracy, service delivery and learner preference require separate evidence. |

**Handoff.** Engineering can implement the screen states and measured web roles. Before accepting Android accessibility, replay the error, crop change, correction and return using TalkBack at large font scale with the keyboard open. Product design should revisit the composition if the source and recognized expression become difficult to compare on the target device.

## Workbook and precision instrument comparison

The [four renders](visual-directions.png) show the same review and corrected solution at 360 × 740 CSS px. Open the [working specimen](visual-specimen.html), choose **Compare visual directions**, and use the two buttons below the screen to switch styles while keeping the current state. The comparison is a light-appearance art direction study. The base specimen also has a dark theme.

| Replay or design decision | Workbook | Precision instrument |
|---|---|---|
| Review the initial sign | A centered serif source on ruled paper distinguishes the worksheet from the editable line below. The source plus and field minus centers were approximately 156 and 77 CSS px from the screen’s left edge. | Left-aligned, equal-size monospaced notation puts both sign centers at approximately 90 CSS px. The worksheet uses a grid and a left edge that carries down to the field. |
| Carry identity into the answer | Warm paper, margin line and italic result make the solution look like a worked answer on the next page. | The grid, dark green edge and monospaced result make the solution look like the readout of the same instrument. |
| Submit, correct, and return | Both versions share the same behavior. The unchanged minus returned x = 7. An incomplete expression kept focus in the field and exposed the error. | The corrected plus survived a crop change, returned x = 4, and survived switching direction on the result and returning to edit. These checks passed in both directions. |
| Stress an unbroken expression | At 320 × 440 CSS px and 200% root text, the field grew to a 629 px inner height with 629 px of content. The page remained 320 px wide. | Under the same conditions the field grew to 593 px with 593 px of content. Both move long content into the page scroll, which can separate the field from the original crop on a short screen. |

**Provisional choice.** Use Precision instrument for the next sign-correction prototype. The two symbols occupy the same column for this fixture, and the outcome keeps the same visual grammar. Choose Workbook for a reading-led experience if comparing steps on real worksheets proves equally effective and the paper treatment better fits the intended identity.

**Evidence boundary.** Measured in Chrome 158.0.8127.88 using the actual DOM range for the source sign and the field’s inset and font metrics for the editable sign. The source is a typeset fixture. Handwriting, a slanted photo or a tight crop can shift the source sign independently of the UI. Screen geometry establishes alignment under the recorded conditions. Learner correction speed and preference remain open. The next case check is to replay both directions on the same real worksheet photo with the Android keyboard visible.
