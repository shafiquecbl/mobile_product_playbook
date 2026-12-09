# Mobile design system review

4 December 2026 · Owner delegated technical review. Research previews use fixture data. The reusable Flutter theme, production app, gallery implementation and shared skills are outside the change scope.

[Visual review](index.html) · [Usage guide](usage-guide.md) · [Foundation inventory](../design-system-audit.md) · [Owner's original design retrospective](../../../cases/first-app/design-retrospective.md)

## Recommendation

Retain the existing theme. On Flashcards, keep the 16 px medium section labels. With the content, phone width and Poppins family held constant, the 22 px alternative adds about 26 px before the count controls. Its three equally prominent headings compete with the format names and main action. [Matched typography comparison](flashcards/typography.png)

On History, distinguish an empty search by retaining the query and offering Clear search. An empty collection gets its own first-use action. When deleting, give Cancel and Delete equal available space. At enlarged text the actions can stack, retaining both labels and equal dimensions.

Use the [usage guide](usage-guide.md) with an approved reference in the next mobile design handoff. These trials justify recording component choice, hierarchy and recovery rules. They do not justify introducing another global color, radius, font preset or custom widget layer. A future request for a materially different visual direction should still start with an owner-selected reference.

## Decision ownership

| Decision | Source of truth and review conclusion |
|---|---|
| Brand, surfaces, typography, radii, control-state colors and sizes | Package. Consume the existing roles. The approved Original and global radius choices already support the relevant silhouettes. |
| Which control deserves prominence, what gets grouped, how state and recovery read | Usage guide plus a tested pattern. Establish the task first. Check the same control in a composed screen and across both brightness modes. |
| Runtime requests, retry and duplicate submission, deletion and undo, assistive focus | Feature code. The research specimens simulate these actions. A theme can style their controls while the application retains responsibility for the behavior. |
| Repeated product-specific colors, symbols and assets | Retain the product association with its subject or tool. Use shared foreground/background roles for the visible label and control; reserve the product-specific identity for a targeted cue. |
| Adding a shared rule | A reviewer links the original decision, tries it on a different task and records the tested behavior. If the same gap occurs in several consumers and native theming cannot express it, propose a package addition with a preview. An isolated screen correction stays local. |
| Owner decision | Request a preference only when equally usable directions change visual character. Technical checks belong to the operator. Design system changes, Flutter implementation and distribution each have separate scope. |

## Actual palette checks

Calculated using WCAG relative luminance for the opaque, unmodified original roles. Values compare foreground with its adjacent fill. Brand overrides, transparency and image backdrops require their own calculation.

| Pair | Light | Dark |
|---|---:|---:|
| Main text on card | 17.92:1 | 15.18:1 |
| Supporting text on page | 6.29:1 | 9.36:1 |
| Primary action text on primary fill | 13.54:1 | 13.54:1 |
| Selected list foreground on selected fill | 11.54:1 | 10.74:1 |
| Field error text on card | 7.19:1 | 8.94:1 |
| Card against page | 1.08:1 | 1.17:1 |

The last row measures separation of quiet surfaces, not a text pair. Keep the flat cards. Where selection or focus matters, provide a clearly visible mark or focus outline, an accessible state and a meaningful label. A subtle difference between two near-white surfaces is insufficient as the only signal for an essential state. [W3C non-text contrast](https://www.w3.org/WAI/WCAG22/Understanding/non-text-contrast.html)

## Evidence and limits

- [Flashcards](flashcards/evidence.md) uses the setup screen and distinguishes the older approval frame from the current source. [Original setup approval](../../../cases/first-app/app-design/approval/18-create-study-material.png)
- [Activity history](history/evidence.md) uses the approved row finishing and studies typed search, empty and delete recovery. [Populated device reference](../../../cases/first-app/evidence/2026-12-02/history-tool-colors.png) · [Deletion reference](../../../cases/first-app/evidence/2026-12-02/history-delete-confirm.png)
- [Independent library pickup trial](transfer/evaluation.md) documents the withheld criteria, the fresh result and which branches the evaluator actually exercised.

The prototypes supply browser rendering and interaction evidence. Mobile screen-reader speech, native software keyboards, real persistence and network behavior require their respective app builds. A follow-on implementation decision should be tied to a reproduced gap in the actual consumer.

## Research scope

The initial audit studied token naming, typography, paired color roles and task patterns. This round additionally checked what a tester can observe for non-text selection contrast, scalable text, radio-keyboard behavior and live status messaging. These procedures inform the tests on the rendered specimens. [Initial source register](../design-system-audit.md#research-sources) · [W3C text resize](https://www.w3.org/WAI/WCAG22/Understanding/resize-text.html) · [Radio group operation](https://www.w3.org/WAI/ARIA/apg/patterns/radio/) · [Status messages](https://www.w3.org/WAI/WCAG22/Understanding/status-messages.html)
