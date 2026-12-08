# Check the actual surface

## Establish the scale and evidence

| Surface | Criteria and test |
|---|---|
| Web or HTML prototype | WCAG 2.2 AA normal text contrast is at least 4.5:1, large text 3:1 (18 pt regular or 14 pt bold, approximately 24 or 18.67 CSS px). Essential component boundaries, states and graphics generally need 3:1 against adjacent colors where the criterion applies. Check labels, errors, visible focus, keyboard access and focus not entirely obscured. SC 2.5.8 specifies at least 24 × 24 CSS px or a defined exception such as adequate spacing. A larger project target is often comfortable. Measure the clickable box. |
| Android | Use labeled controls with logical traversal and approximately 48 × 48 dp or larger interaction areas as platform guidance. Specify text in scalable units and respect system font scale. Check the actual build with TalkBack, touch exploration, a large font, soft keyboard and navigation insets. Test Switch Access or alternative input when the action requires special movement. |
| iOS | Design for a comfortable 44 × 44 pt hit region following Apple's UI Design Tips. Use text styles that support Dynamic Type. Test accessibility sizes, VoiceOver order, traits, actions and return focus on an iOS build. Use Reduce Motion settings when animation carries meaning. |
| Non-web software generally | WCAG2ICT explains how WCAG concepts apply to software. It is informative guidance. Keep each platform's unit, semantics, settings and evidence explicit. A CSS rectangle is a browser measurement. |

For web contrast, normal-text thresholds apply to relevant text including meaningful helper text. The criteria have exceptions such as inactive controls and logos. Calculate from the unrounded ratio. Black on white is 21:1. For opaque six-digit sRGB colors, from this folder run:

```sh
python3 scripts/contrast.py '#777777' '#ffffff'
```

Without Python, normalize each channel to 0–1, linearize it (divide by 12.92 up to 0.04045, otherwise raise ((c + 0.055) / 1.055) to 2.4), then combine with weights 0.2126, 0.7152 and 0.0722 for R, G and B. Divide the lighter luminance plus 0.05 by the darker plus 0.05. Compare at full precision. For translucency or imagery, inspect the rendered composite across plausible backgrounds. A token pair alone cannot prove contrast over variable photography. Use an opaque backing if necessary.

## Stress the design

- **Composition and reading.** Run identical content through both candidate directions. Check real titles, body, domain symbols/numerals, localization and fallbacks. Change just the state that should change priority. A quiet caption must still be readable.
- **Reflow.** Check the narrow supported width, long labels and enlarged text with real content. On web, test 200% text resize and relevant 320 CSS px reflow separately. Let text wrap, controls stack and the page scroll. Exercise an open keyboard or reduced available height and differentiate simulation from native IME testing.
- **Input and semantics.** Specify the accessible name, role, value/state, initial focus and error association for critical controls. Trace screen traversal, visible focus, editing, submission and return. Give a meaningful alternative to drag-only actions where applicable. After choosing an option in a collapsible control, verify that the committed choice is perceivable when closed and exposed as selected when reopened. Change it back and repeat. Report what a semantic tree confirms and what requires listening to a screen reader.
- **State and perception.** Check visible words or shapes alongside color for selection/error. Compare focus on each adjacent surface. For pending, error or success, define what gets announced and where focus stays or moves. Respect reduced motion for meaningful transitions. A theme pairing only supports a tested mode.
- **Assets.** Record source/creator and rights basis for images, icons and fonts. Distinguish installed platform fonts, team-created fixtures, licensed files and unknown origin. A visually appealing asset with unknown rights is a placeholder. Choose a system or owned alternative for the specimen. Keep the information accessible if the decorative layer disappears.

A visual inspection can establish a clipped label or a confusing hierarchy. A computed style can establish a proposed color ratio. Only a real interaction can establish behavior on that artifact. Automated checks cover a subset. Record exact settings and condition with the result.
