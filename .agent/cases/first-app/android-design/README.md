# Math Solver AI · Android design review

29 November 2026. Three R1 screens for developer review. [Home](home.png) · [Focused Equation Editor](editor.png) · [Answer](answer.png) · [Side-by-side design source](screens.html) · [Earlier clickable prototype](../interaction-prototype.html).

## Screen contracts

| Screen | Primary task | Behavior for Android implementation |
|---|---|---|
| Home | Choose Type, Camera or Gallery. The worked example opens the populated editor. | On return, place Resume above the three routes when a draft exists. Keep its input source. The pencil is decorative and has no focus stop. |
| Equation Editor | Read and edit the equation with one keyboard open. Submit with Solve. | The four shortcuts insert x, a square exponent, a minus sign or an equals sign at the selection. Do not move focus away from the editor. An empty input disables Solve. Preserve the caret on keyboard dismissal. Keep the action above the current IME inset; compact layouts move the title into the app bar and scroll the editor body. For a long expression, follow the caret horizontally. On submit, preserve the revision and expose pending status. A failed request returns retry/edit with the draft intact. |
| Answer | Read the submitted question, both roots and the first explanation. | Show next step reveals the zero-product reasoning. Edit restores the submitted equation; New starts an empty task. Linear results can omit the graph. Plot from coefficients and place numerical labels on intercepts. Announce the roots and first reason in reading order. Treat the graph as one described illustration. |

## Production values

Use 18 dp side insets, 56 dp Home routes, 48 dp minimum action and shortcut targets, and 11 dp button corners. Use native sans (Roboto or system sans) for controls and body, and a system serif for titles and math. The review render uses Georgia with a serif fallback. Title 34 sp, Home title 43 sp, field 27 sp, roots 30 sp, body 16 sp, labels 14 sp. Allow native font scaling and wrapping. Use one book mark and one wordmark component across all three screens. The original ImageGen Home drawing supplies the decorative pencil. Build interactive controls as native components. [Android accessibility guidance](https://developer.android.com/guide/topics/ui/accessibility/apps)

Use paper #FAF9F5 with ink #20332A (12.71:1), white on action forest #243D30 (11.76:1), and sienna #924225 on paper (6.58:1). Values are calculated from opaque sRGB design tokens. Roots retain numeric labels. Keyboard chrome follows the user's installed keyboard and theme. Keep safe drawing and keyboard insets separate and consume the bottom inset once. [Android window insets](https://developer.android.com/develop/ui/compose/system/insets-ui)

## Review evidence

- ImageGen supplied [Home](concepts/home.png), [Editor](concepts/editor.png) and [Answer](concepts/answer.png) first. The final review plates normalize their shared chrome, typography, graph geometry and keyboard placement. The [generation prompts](concepts/prompts.md) are retained.
- All three exports are **1080 × 2400 px**, matching the recorded Samsung SM-G998B. The design source uses a 360 × 800 reference layout exported at 3×. This is a design scale; native logical density remains device-dependent.
- Editor uses the complete bottom 990 px of the [actual Samsung keyboard capture](../evidence/2026-11-27/manual-ready.png). A pixel comparison over that rectangle produced zero differences. On the review grid the field spans y=184–250, Solve y=413–461, and the keyboard begins at y=470. No scroll was required for the three reference screens.
- At 320 × 640 with a 40 px equation and 42 px main heading the initial editor clipped content. The compact title treatment corrected it. On replay, the field ended at y=196, Solve started at y=290 and ended at y=338, and the keyboard began at y=347. This was a browser layout stress test.
- For production acceptance, Android QA should open the focused field on a native build, type and select a long expression, insert a square, dismiss/reopen the keyboard and submit with large system text and TalkBack. No phone was attached to ADB during this design pass.
