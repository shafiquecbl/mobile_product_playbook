# A surface family through a reservation

3 December 2026 · [Open the four working specimens](index.html) · [Compare them at a glance](comparison.png) · [See the interrupted reservation](recovery.png)

The VPN board established how a fill, stroke, rule or translucent layer changes one utility screen. This transfer holds the image, writing, hierarchy, radio choices and primary action in the same position on four fictional museum screens. The visitor selects a time, reviews one admission, handles an interruption and receives confirmation. Reopening and cancelling a change preserves the confirmed reservation. All state stays in the preview.

## What transfers

| Treatment | Time selection and focus | Review and recovery | Reason to try it |
|---|---|---|---|
| Filled | White panel on a pale green canvas. A tinted row and a solid radio center show the selected time. A blue ring surrounds the entire focused row. | A solid white sheet separates the confirmation from the page. Its error message gets a warm fill and a leading edge. | The change in fill can group several related controls without a dense run of borders. |
| Outlined | The canvas and panel share a color. A doubled inset line around the active row gives it priority among singly outlined peers. | The sheet keeps a visible edge. The radio center and error text preserve state if thin strokes are hard to see. | The photo and primary action can retain prominence while comparable controls stay distinct. |
| Flat and ruled | Paper continues through panel and options. Bottom rules align the choices. A heavier selected rule and the radio mark communicate the current decision. | The square sheet repeats the geometry of the image and action. The primary button provides the largest solid shape. | Sparse controls can keep one continuous reading surface. With many rules, test whether adjacent actions still look actionable. |
| Frosted overlay | The date sits over the photo with a blurred backing. Selection and detailed reading remain on solid surfaces. | The sheet uses a stronger backing than the date because it carries more text. Opaque mode replaces both backings while retaining the current selection and retry action. | Material can express overlap without applying translucency to every row. The static date chip is an original experiment. |

**Controlled properties.** All four use the same local image and crop, two time choices, shared 1rem base text, 2.45em title, tabular numeric labels, 46px minimum row height, 3px focus ring and 12px panel inset. Radius, boundary, fills and material are the intentional differences. The replay compares the relative position and size of six landmarks and allows up to 2 CSS pixels for rounding. It assesses the finish as a family. Use the earlier [shape and accent controls](../index.html?set=all) to narrow a preference to one variable.

**Role reuse.** Daytime action and selected mark both resolve to #264E35. Dark mode maps both to #C7E8A3. Daytime filled card/sheet resolve to #FFFFFF, nighttime to #29352B. Supporting text changes from #455649 to #C3D1C3. The focus ring goes from #0059A7 to #A3C8FF. The same roles feed radio, review and sheet, while the selection, retry and committed values remain independent. The pavilion photograph is the program's local generated fixture. Its alt text is empty because the date, place and entry facts are all available as text. The arch mark is drawn locally. System sans-serif supplies the typography. [Theme rules](admission.css) · [Study image provenance](../../directions/README.md)

## Sources that changed the specimen

Consulted on 3 December 2026. The finish question led to Apple's material session and IBM's layering model. The functional follow-up used W3C's dialog and radio practices and searched for narrow reflow and contrast limits. The latter route added keyboard return, a visible state after cancellation, and computed foreground/background tests in addition to the visual comparison.

- Apple's treatment of materials for controls and navigation informed the limited application of translucency. A photo overlay and a modal use different opacities here. Native optical behavior remains a device question. [Apple's material session](https://developer.apple.com/videos/play/wwdc2025/219/) · [Apple materials guidance](https://developer.apple.com/design/human-interface-guidelines/materials)
- IBM's example of explicit and contextual surface tokens informed the mapping from shared selection and surface roles to the different backgrounds. [Carbon layering and color](https://www.carbondesignsystem.com/building-blocks/foundations/color/guidelines)
- W3C's interaction guidance informed arrow-key selection, modal focus entry, forward and reverse focus cycling, Escape and return to the calling control. Native radio and dialog elements supply the semantics. [Radio group pattern](https://www.w3.org/WAI/ARIA/apg/patterns/radio/) · [Modal dialog pattern](https://www.w3.org/WAI/ARIA/apg/patterns/dialog-modal/)
- W3C's reflow and contrast explanations informed compact width, the 4.5:1 minimum for normal text, and tests against actual role pairs. The 200% control doubles the specimen's type size. [Reflow](https://www.w3.org/WAI/WCAG22/Understanding/reflow.html) · [Minimum text contrast](https://www.w3.org/WAI/WCAG22/Understanding/contrast-minimum)

## What ran

Chrome 158.0.8127.89 on macOS. The [replay](replay.py) opens the local board with Playwright. Run it with Python 3.9+, Playwright for Python and installed Google Chrome. Pass `--capture` to refresh the images.

| Condition | Observed result |
|---|---|
| Four widths × two appearances × two specimen text sizes × four finishes | 64 specimen runs at 320×568, 390×760, 820×900 and 1480×810 CSS pixels. Each run selected 14:00 by keyboard, opened the sheet, cycled focus, dismissed with Escape, reopened, hit the simulated interruption, retried and confirmed 14:00. Backing out of a proposed 10:30 change preserved the 14:00 receipt. |
| Narrow and enlarged | The document, panel and open sheet stayed within their horizontal bounds. Radio, time and daypart could wrap without overlapping. The time rows, primary action and retry retained at least 44px height. All six compared landmarks stayed within the 2px tolerance across finishes. |
| Focus and text | The focused radio row had a 3px outline. Its role color cleared 3:1 against the adjacent panel in every appearance and finish. The lowest of the six sampled opaque text pairs per specimen was 6.43:1 in light appearance and 6.16:1 in dark appearance. |
| Frosted backings | The effective text background was bounded by compositing the resolved solid color over black and over white in sRGB. Date at 74% and sheet at 83% cleared 4.5:1 at both extremes in both appearances. The opaque preview and browser-emulated reduced-transparency preference removed blur. Switching the preference while recovering kept 14:00 selected and focus on retry. |

**Decision status.** Four finish families have cross-task browser evidence. The other six VPN treatments have their original utility specimens. The 14 product-led directions are research, six have walking-guide examples, and four dashboard arrangements demonstrate layout. None of those counts measures taste or task performance. The owner has yet to select a new direction for a product from this comparison. Native rendering, screen-reader speech and gestures, outdoor readability, real reservation behavior and participant task performance are open. No production or standalone-skill transfer claim follows from this board.
