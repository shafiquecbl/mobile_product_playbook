# Sill Studio production brief

## Observed on the phone

The operator opened the actual upright and angled shots from Conceptzilla’s [AI Home Match Mobile App Design](https://dribbble.com/shots/27937789-AI-Home-Match-Mobile-App-Design). The upright editing phone spans approximately 242 × 526 image pixels, from x246 to x488 and y132 to y658, in the supplied upright board. Photography occupies roughly the upper quarter. The writing area, suggested additions, region and housing choices occupy one quiet white work surface. The angled close-up makes the field's own bottom tools, hairline edges, compact corner radii, modest medium-weight headings and selected coral controls especially legible. Reference proportions are observations, not exact source tokens. The owner selected this class of finish. The reference assets stay outside the prototype.

## Must survive

Show a populated draft that remains directly editable. In the first phone viewport, reveal the lifestyle text, daily routines, budget, area, commute and the primary review action. Use a compact regular-weight humanist/grotesque hierarchy, quiet field fills, squared-soft control corners, fine borders and a single warm action color. The photo gives the home search a tangible setting without displacing the controls. Passive extracted tags, a property listing or a launch screen would change the commissioned state.

## Original to this product

Sill’s diagonal architectural mark, courtyard image, working copy and brief are original. Lay out the note and two-state routine switches above paired price and area selectors. Give the commute its own inline two-value editing route. Group control labels outside each control so its value remains visually dominant. Use an original coral-orange primary surface with dark ink. Example data describes a Portland buyer. The review screen returns to the draft or runs a transparent, local fixture search.

## Proof

Render the HTML/CSS controls at exactly 390 × 844 CSS pixels. Inspect the screenshot and compare the editing region, type hierarchy, control shape and first actionable field against the two references. Change the note, a routine, area, budget and commute and inspect the next review. Reopen the editor and check retention. Record browser evidence separately from owner approval and device testing.

## Input provenance

The production operator saw both supplied reference bitmaps through view_image, their stated approval scope, the current task brief and the distributed mobile-visual-accessibility skill. The operator also used the host ImageGen skill for the requested original asset. The built-in image tool received the exact text in [image-prompt.txt](image-prompt.txt) and zero referenced image paths. The reference images were not passed as image-generation inputs. The architecture photo was the only generated bitmap used in the interface. HTML/CSS/JavaScript rendered the typography, controls and original SVG symbols. The generator did not render the UI.

## Final handoff

[Live prototype](http://localhost:8795/home-match-trial/studio/) · [Default 390 × 844 browser capture](phone.png) · [Commute editor](commute.png) · [Changed review](review.png) · [Browser observations](browser-evidence.json)

**Observed finish.** The final image is a Chrome screenshot at device scale 1. The visible courtyard covers y0–196, slightly less than one quarter of the viewport. The panel begins at y197, the text field at y249, routine choices at y421 and the 49px review button at y777. The source phone has its panel at roughly y220 and note at y314 after normalizing its upright display to 390 × 844. Our editor reaches writing sooner and spends the saved space on the explicit commute and budget controls. Its 126px note is shallower than the source's approximately 185px input region. The comparable chip crop shows compact warm selected marks and cool neutral alternatives with adjacent labels on a shared baseline. The source uses smaller suggestion controls and more space for narrative input. Our type treatment was revised from a 36px system title to 30.24px medium-weight DM Sans after comparing the first render at phone scale. The owner has not evaluated the final specimen.

**Reusable values.** Use 20px content gutters, 18px section intervals, 6–8px field/control radii and a 14px upper panel edge. Installed fallback type is Helvetica Neue or Arial. Use medium 30.24px/31.75px for the photo title, 17.12px/22.26px for section headings, 14.77px/21.12px for prose and 12.64px for routine labels. The primary action uses dark ink on coral, selected choices add a checkmark, and unused choices carry a plus. Focus uses a 3px brown outline except for the 2px note boundary. The price and location controls reflow from two columns to one at compact widths; available choices are fixture values.

**Asset register.** The courtyard is a project-bound [original generated image](courtyard.jpg), exported as a 1536 × 1024 JPEG from the built-in ImageGen output. It is an atmospheric CSS background. The dark-brown fallback keeps the brief available when art is absent. The operator drew the inline brand and action icons. Buttons and fields have text names independent of their icons. The local variable [DM Sans font](dm-sans.ttf) comes from [Google Fonts](https://github.com/google/fonts/tree/main/ofl/dmsans) under the bundled [SIL Open Font License](font-license.txt). No reference design assets are shipped.

| Condition | Expected | Actual | Evidence |
|---|---|---|---|
| Default editor | All five editable inputs and review in the first phone view | Exact 390 × 844 CSS viewport and PNG, page height 844px | Rendered and inspected |
| Edit and review | Committed changes appear in the next step | Typed new note, activated Cooking, chose $750,000 and Beaverton, saved transit at 35 minutes. Review showed every new value. | Exercised in Chrome 158 |
| Leave or resume | Cancellation discards a tentative change. Returning or reloading preserves committed choices | Escape closed the commute dialog and restored trigger focus. Returning from results focused the note. Reload retained all five inputs. | Exercised in Chrome |
| Local fixture matching | Search applies chosen area, budget and journey | Meadow bungalow, $598,000, 16 min by transit, matched the changed brief | Exercised in Chrome |
| Narrow width and focus | Complete the editor without horizontal overflow or footer occlusion | At 320 × 500, page width 320px. Tab from commute reached the review button with its bottom at 482px. At 200% root text size a 368-character note scrolled within the field with page width still 320px. | Browser keys and geometry |
| Semantic controls | Note, choices, selectors, commute, action have meaningful names | Browser accessibility tree exposed textbox, comboboxes, named journey action and individual toggle buttons with their true or false pressed states. | Inspected browser tree |
| Opaque contrast and decorative image loss | Read primary text and exercise the task without the image | Primary 6.25:1, active chip text 7.51:1, muted labels 5.78:1, note 14.93:1, Change 7.44:1. White title over its solid fallback 11.84:1. For the shipped crop, sampled full-white headline stroke interiors against an identical text-hidden render, minimum 3.21:1 at 30.24px. Review also worked with imagery disabled. | Calculated, sampled and exercised |

**Open checks.** Product owner evaluates the finished appearance against the supplied benchmark. Device QA owns a real phone keyboard, screen reader announcements, platform text sizing, safe areas and hardware touch checks. The working prototype uses local fixture listings, discrete budget/area options and local browser persistence. Production AI interpretation, listing inventory and actual travel times are outside this editor trial.
