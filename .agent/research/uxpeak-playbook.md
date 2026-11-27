# Studying the UXPeak UI/UX Playbook across mobile products

27 November 2026 · Full user-supplied PDF, 144 PDF pages. Page references below use the printed numbers. Add one to reach the corresponding PDF page. The front cover precedes printed p. 1, printed p. 142 closes the instructional material, and the final unnumbered page advertises a course. The study covers the illustrated book. The [public video and psychology study](03-uxpeak-study.md) covers a separate source.

The book is most useful when a team already knows the person's task and has real content to design with. Its paired examples make a concrete question visible: which part of this screen should someone notice, interpret or act on next? Our method is to keep the task and content fixed, explain what changed between the versions, and check whether that change helps the person reach the intended outcome. Some examples change several things at once. They give us candidates to test, with no way to attribute the outcome to any one change.

To apply the material to a screen now, load the [UXPeak design review skill](../../.agents/skills/uxpeak-design-review/SKILL.md). It selects an applicable technique and returns a design decision the current phase can use.

## Reading map

| Printed pages | What the examples teach | A question to carry to another product |
|---|---|---|
| 1–5 | The flight-search examples separate visual appeal, a usable booking form, and their combination. The table of contents gives starting pages. Consistency also receives its own discussion on pp. 37–45. | What information and action would still have to work if we removed the decorative image? |
| 6–11 | In the cart, button weight, product imagery and quantity can all compete with checkout. In the dashboard tiles, enlarging the metric label can obscure the value people came to compare. | Which value or consequence must be visible before the primary action? |
| 12–23 | Proximity assigns labels to fields. Alignment supports comparison. Contrast can come from type, size, color or boundaries. Simplifying an icon or reversing the meaning of a checkbox can make the task harder. | Can someone identify which control changes which object, and what selecting it means? |
| 24–36 | The same sidebar or chart gains structure through spacing. The pizza card changes what is read first. A marketplace form borrows structure from the listing it will produce. An oversized ice-cream image can compete with everything below it. | Does this layout reflect how a person chooses, compares or creates the content? |
| 37–48 | Repeated button roles, card actions, image crops and icon styles build expectations. A selected tab can deliberately differ. Delivery illustrations and sender avatars add cues when their meaning is clear. | Does a variation signal a different state or merely a different designer? |
| 49–64 | A dropdown needs to stand apart from the page underneath. On a map, floating controls encounter a changing background. Borders, surfaces, shadows and translucency are alternative ways of separating layers. | What must remain distinguishable when the background changes? |
| 65–70 | Brand color used throughout a portfolio screen can weaken emphasis. Light and dark surfaces change the visual hierarchy. An error needs a cue someone can perceive without distinguishing red from green. | Can someone identify the action and read each state in either theme? |
| 71–96 | Typography covers family and licensing, number of families, character count, reading width, paragraphs, subheadings, weight, contrast, size, leading and alignment. The combined redesign shows how many decisions affect one reading task. | Which real strings, scripts, numbers or symbols would disqualify this typeface or layout? |
| 97–108 | The book distinguishes thinking, physical manipulation and time. Playback controls, property listings, resume-watching and checkout illustrate different costs. The chair example exposes variants and quantity without a detour. | Is the expensive part finding an action, performing it, waiting, or recovering from a wrong commitment? |
| 109–121 | Recipes can be exposed directly. Verification codes and payment forms benefit from input-specific behavior. Password entry and destructive confirmations illustrate the different costs of repetition and mistakes. | Can a person complete the form with paste, autofill, correction and cancellation available where relevant? |
| 122–134 | Product copy can be chunked and arranged for comparison. A competing offer can interrupt signup. Form width, overlapping imagery and one-handed reach depend on available space and context. | Which information earns its space, and what happens when the viewport, grip or text size changes? |
| 135–142 | An empty project list calls for a first action. A missing page calls for recovery. Navigation examples add icons and grouping to make destinations easier to distinguish. The closing page invites further practice. | Can someone tell why the screen is empty and choose one appropriate next action? |

## From an illustrated example to a design decision

### 1. Set priority according to the current task

On pp. 6–10, a cart contains product information, quantity, removal, continued browsing and checkout. Giving all actions equal prominence makes the person interpret each one before proceeding. But a shopper editing a cart still needs a discoverable removal action. The design question is how to emphasize the usual next action while keeping the other legitimate tasks available.

In a transit app, the departure and platform may deserve more emphasis than the station photograph. During a cancellation, the changed status and alternative route can take precedence over the original departure. Review both states using the same question: “Can I still make this journey?” A screen with a strong primary button can fail if the information needed to decide sits below it.

### 2. Make relationships visible before removing content

On p. 12 the same label initially sits equally far from two fields. Moving it closer to its own field resolves an ambiguity without changing a word. On p. 15 the illustrated removal list changes the instruction and the meaning of a checked box. Spacing can fix the first problem. The second requires making selection, wording and consequence agree.

For a booking form, associate the date, guest count and any validation message with the field they describe. Then try a translated label that wraps to two lines. For a file manager, select two of three files and inspect the confirmation. It should name or count the selected items accurately. The screenshot alone cannot tell us what will actually be deleted.

### 3. Choose density and layout from the act of comparison

The whitespace scale on pp. 24–28 makes repeated relationships predictable. It does not determine how much belongs on a screen. The pizza example on pp. 29–31 favors appetite appeal. The listing form on pp. 33–34 helps a seller anticipate what a buyer will see. These are different decisions about content order.

For meal discovery, an image may help someone choose what looks appealing. For repeat grocery ordering, pack size, unit price, quantity and availability may deserve the first row. For a field worker comparing ten jobs, large cards could hide adjacent jobs that need to be compared. Try the densest realistic data, the longest useful label and a narrow screen. Check whether both items being compared can still be read without losing their relationship.

### 4. Give color, imagery and depth a job

On pp. 37–45 the repeated styles help people recognize equivalent actions across cards. A filled active icon among outlined inactive tabs illustrates a meaningful exception. On pp. 49–64 the purpose of a shadow varies from establishing an overlay boundary to achieving a particular visual style. On pp. 65–70 the portfolio and form examples connect color with emphasis and status.

In a delivery app, a floating location control needs to stay recognizable over roads, water and map labels. Compare an opaque surface, a border and a shadow over the same three regions. In a support inbox, “Waiting for customer” and “Resolved” should remain distinguishable in monochrome. In a media app, an artist image can support recognition, but an album title over variable artwork needs a stable text treatment. Spend effort on the failure actually present before selecting an effect.

### 5. Test a font with the product's content

The editorial, skincare and technology examples on pp. 71–74 show how a font can convey character. The reading examples on pp. 75–96 show what to examine after the first impression. A large, light display heading may work at one line while the same weight fails in a compact caption. The whole page can become harder to scan even when every individual label is legible.

Build a specimen from the intended app: a long station name, a departure time, a price with currency, a localized error, and a two-paragraph explanation where relevant. Compare candidate families at equal rendered size, inspect required glyphs and fallback, then enlarge system text. Check line breaks, truncation, clipped marks and whether the intended reading order survives. Verify usage rights before bundling a font. The deliverable is a reason for the choice and examples it supports.

### 6. Count the right interaction cost

On pp. 97–108, keeping playback controls nearby saves travel and search. A resume row saves recollection. Checkout autofill saves repeated entry. These mechanisms can change independently. An extra review step can cost one action while preventing a much costlier correction.

In a podcast app, compare resuming the same episode from Home versus finding it again in the library. Record navigation steps and whether the same timestamp is restored. In a booking app, compare direct confirmation with a short review using a plausible wrong date. Record the mistaken commitment, whether it is reversible, and the work needed to correct it. Tap count alone would reward the faster mistake.

### 7. Design input and recovery together

On pp. 113–121, segmented code entry, inline password feedback and a named destructive action all clarify what is expected. They also carry implementation costs. Four beautiful code boxes can fail a single paste. Feedback shown after each character can interrupt reading. A prominent destructive action with vague copy still leaves the user guessing.

Exercise whole-code paste, correction in the middle, and a failed submission with valid fields already filled. For deletion, include the object, consequence, safe exit and recovery if the product offers one. On pp. 135–139, first-use emptiness and errors call for different responses. In an inbox, “no messages yet,” “no filter matches” and “could not sync” need different actions. Show Compose, Clear filters or Retry only where each is meaningful.

## How much authority to give a tip

| Book suggestion | Practical decision |
|---|---|
| A spacing scale simplifies repeated choices (pp. 24–28). | Start with a small scale. Preserve grouping when labels wrap or content expands. A particular multiple is a team convention. |
| One or two families, target line lengths and a body-size starting point (pp. 74–76, 89–91). | Use them to generate specimens. The book itself allows exceptions. CSS pixels, Android text scaling, typeface metrics and script length are different quantities. Check the rendered text and the intended content before fixing tokens. |
| Contrasting text and redundant state cues (pp. 20–21, 69–70, 92). | Measure the foreground against its actual background. WCAG's web text criterion uses 4.5:1 for ordinary text and 3:1 for large text, with defined exceptions. Android gives its own guidance. A passing ratio still leaves size, clipping and naming to check. [W3C contrast](https://www.w3.org/WAI/WCAG22/Understanding/contrast-minimum.html) · [W3C use of color](https://www.w3.org/WAI/WCAG22/Understanding/use-of-color.html) · [Android accessibility](https://developer.android.com/guide/topics/ui/accessibility/apps) |
| Fitts's law and memory limits in the interaction-cost section (pp. 98–101). | The text under the choice heading on p. 100 repeats the motor-target example. Target size and travel can explain a pointing cost. They cannot tell us the best number of visible options. Likewise, the cited memory number does not set a menu limit. Check which options need comparison and what the person must remember while acting. |
| Dark theme, destructive-button position and thumb reach (pp. 68–69, 119–121, 133–134). | Treat comfort as an individual outcome. Try both themes, left- and right-handed use, keyboard open, and the target platform's native dialog in both layout directions. Android recommends at least 48 × 48 dp touch targets. The target can extend beyond the visible icon. [Android accessibility](https://developer.android.com/guide/topics/ui/accessibility/apps) · [Android layout directions](https://developer.android.com/training/basics/supporting-devices/languages#SupportLayoutDirections) |
| Consistent card heights, two-column detail and layered imagery (pp. 42–43, 124–125, 131–132). | Compare alignment benefits against hidden terms, truncated translations and a misleading reading order. On compact screens or with large text, allow a stacked layout when it preserves the task. [Android adaptive layouts](https://developer.android.com/develop/ui/compose/layouts/adaptive/support-different-display-sizes) |

## Two transfer exercises

These are worked desk comparisons on invented products. They demonstrate how to reason with the material. They supply no measured user outcomes.

**Public transit.** Someone needs the last train home. Sketch A puts a station photograph above the next departure and a small disruption badge. Sketch B uses the same facts but groups service status, time, platform and alternate route at the top. Trace a normal departure and a cancelled one. Both versions can show the time. Only B, as specified, exposes a usable alternate without scrolling past the image. Prefer B for this task. Reconsider the image hierarchy for a station-identification task, where seeing the entrance could be decisive. This draws on pp. 6–12, 29–31 and 65–70.

**Field inspections.** An inspector returns after losing connectivity. Sketch A shows an empty submissions list with “Create inspection.” Sketch B shows the retained draft, an offline status and an option to resume. A is appropriate for the first-ever empty account. For an interrupted submission it risks creating a duplicate. Prefer B if the draft exists. If storage failed, disclose that fact and offer the available recovery. An implementation test should interrupt submission, reopen and count submitted records. This draws on pp. 97–105 and 135–139.

## Where this fits in the workflow

- **Discovery and scope:** let observed needs establish the task. A polished example can inspire an alternative, but it cannot establish who needs the product or which feature belongs in the first release.
- **UX and behavior:** choose the decision under review, sketch two alternatives with the same content and exercise success, error and return. Record what the operator actually saw and what remains a prediction about people.
- **Visual design and accessibility:** use representative content to choose hierarchy, type, color roles, spacing, target areas and image treatments. Check the most adverse realistic state before standardizing a component.
- **Monetization:** judge an offer beside the task it interrupts. An ad can be clearly labeled yet occupy the space needed for the user's decision. Evaluate visibility, dismissal and return to the task. The book's checkout examples provide interaction ideas, while commercial policy and pricing need their own sources.
- **Handoff and QA:** preserve the example, its expected behavior and the condition that would invalidate the choice. A later reviewer should be able to replay the decision on another screen or build.

For a new app, begin with one sentence: “On this screen, the person needs to decide ___ using ___.” Set the two versions beside each other with that information and a difficult real input. This turns a visual preference into a question the team can inspect.

## Checking the reusable skill

The skill was exercised on written briefs on 27 November 2026. Independent operators received no prior answers. The cinema prompt held the scope constant: a 360px Tonight listing with title, time, venue, Save and an occasional still, for a welcoming neighborhood festival selected by its programmers.

| Trial | Observed output | What this checks |
|---|---|---|
| Cinema, unaided | The reviewer proposed a paper-colored schedule with a time column, titles and Save. They identified crowding and missing-image risks. | A capable reviewer can independently reach a suitable direction. The baseline described one composition. |
| Cinema, with the skill | A different reviewer compared a lobby programme and a film contact sheet using identical screening data. The latter traded scan density for imagery. They selected the programme because the task was time-sensitive and stills were uneven. They specified a missing-image fallback, large-text stacking and a visible saved state. | The visual branch produced a concrete aesthetic choice, an alternative and a reason to prefer one. The cinema identity was the operator's proposal. |
| Appointment confirmation, with the skill | A third reviewer chose hierarchy, offer, input-retention and recovery techniques. They kept the existing brand, proposed a secondary membership entry if the offer was optional, and specified separate replays through dismissal and system Back with a partially typed field. | The same skill narrowed its scope when visual identity was already settled. The reported data loss remains a hypothesis until reproduced. |

These are design-review outputs from descriptions. Rendered appearance, native behavior and preference were outside the trials. A team member can perform the first checks independently using the same content at narrow width and large text, or by replaying Back with known field values.
