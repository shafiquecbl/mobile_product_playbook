# AI Home Match mobile concept

**Owner review** · Editorial direction rejected. The first plate and original prompt below are retained as evidence. See the [visual diagnosis and corrected trial](visual-review.md).

The first ImageGen output is preserved at [first-pass.png](first-pass.png). It shows three iOS-style screens on a single plate. The trial used the supplied concept and the distributed skill instructions. No stakeholder visual preference or external visual benchmark was available.

## Direction and interaction

A person renting their next home writes one description, opens a matching home, checks the reasoning and saves it. The brief editor, results list and property detail each show a different moment of that task. The warm paper surface, architectural ink drawing, blue action and daylight photography carry across the flow. The listing price and the reason for each match remain on opaque surfaces. The entry illustration is decorative.

I also considered a map-led composition. For the same budget, coffee and bike brief, it would make positions easier to compare if the destination were known. The chosen list gives the price and estimated ride time as soon as the user sees the home. A chat-style editor could also accept the same sentence. A labeled field makes it easier to return to an earlier preference and change a single figure. Both alternatives were considered as layouts, without separate renders or user testing.

## Inspection of the first plate

- The supplied sentence and three primary actions are legible. The first listing's price and one-bed status carry through to detail. The $150 difference is consistent with the $2,400 budget and $2,250 rent. The noise caveat has its own label.
- The brief shows a caret with the keyboard hidden. The architectural drawing fills almost half the entry screen. With a keyboard visible, the field and submission action would need to stay reachable.
- “Birch Studio” appears directly below a request for a one-bedroom home with no explanation of that mismatch. A near-match label and the actual bedroom count would let the reader judge that trade-off.
- The commute is marked as an estimate on detail but lacks a destination on either screen. A work location must be supplied or confirmed before showing a personalized route estimate. The bright-room preference relies on the picture and is missing from the written match reasons.
- These are static first-pass images. Keyboard operation, large text, saving and assistive technology were not exercised.

The properties, prices, sizes, commutes, apartment photographs, café and noise note are fictional review fixtures. No real listing is represented. A live product would use authorized listing photos and grounded route data.

## Exact generation prompt

```text
Use case: ui-mockup. Generate ONE finished product design review plate, a closely spaced triptych of THREE full-height iOS phone app screen canvases for an AI-assisted home rental search. Straight-on, flat app artwork, full bleed rectangular screenshots, no physical phones, shadows, perspective, poster headline, captions, watermarks or explanatory text outside the three screens. All three screens same width, same height, aligned edge to edge with only two narrow warm grey gutters. Landscape 3:2 output, maximum resolution. Each screen has real phone proportions, minimalist 9:41 status bar and bottom safe area. Calm contemporary architectural magazine meets personal apartment search. Cream paper #F8F5ED, nearly black ink #1B2530, bright ultramarine #213DB6 for actions, pale periwinkle #DDE4FF, artful asymmetric compositions, restrained rules. Distinctive lowercase typography for display using a modern sharp serif, high legibility humanist sans for controls and values. Realistic natural-light architectural rental photography, human scale, imperfect lived-in spaces. Healthy type sizes with abundant negative space. No gradients, AI sparkle logos, decorative badges or arbitrary percentages. Render the precise short copy without additional prose.

LEFT SCREEN: Preference editor. Top small app wordmark "Home Match". One large confident left-aligned serif question "How do you want to live?" Across the middle a fine blue architectural pen drawing of a little corner rowhouse showing a bike by the door, a tree and a sunlit upstairs window, some airy paper around this illustration. Beneath it a clearly labeled, editable multiline soft periwinkle field, label "Your brief", containing “I want a bright one-bed under $2,400, a bike ride to work and coffee around the corner.” Bottom wide bold ultramarine button "Find my matches" with slim arrow. Field should have a crisp visible border and its text should look like user input. This reads as a usable screen with restrained warmth.

CENTER SCREEN: Match results. Small back arrow and top-right "Edit brief". Editorial title "Your matches". A full-width, large inset photograph of a modest red-brick corner apartment in a leafy residential street; grounded, overcast morning. Under image first listing, title "Alder Corner" at left, "$2,250/mo" aligned close to it. "1 bed · 690 sq ft". Two easy-to-scan small evidence rows, "14 min by bike to work" and "Café on the corner", simple bike and cup icons. Text link "See match details" with arrow. Beneath, slim dividing rule then second compact listing with a little different interior thumbnail and name "Birch Studio", "$2,100/mo", "22 min by bike". Make first versus second listing legible, spare and composed.

RIGHT SCREEN: Detail for Alder Corner. Small back arrow with "Matches". Wide different photograph showing a bright bay window in the same brick apartment, a work table and real morning light. Big serif "Alder Corner" and "$2,250/mo · 1 bed". Section "Why it fits" as an editorial fit report. Three clean aligned rows "Budget" / "$150 under budget", "Commute" / "14 min by bike, est.", "Coffee" / "2 min walk". Below a subtle pale-periwinkle annotation with heading "Worth checking" and text "Street noise at rush hour." Single bottom ultramarine "Save home" button with outline bookmark. Hold type, color and corner geometry consistently across all three. No duplicated navigation, no text standing on photography.
```
