# Scientific calculator research

The [final v1 scope, API and follow-up reference checks](calculator-v1.md) supersede the proposed decisions below.

1 December 2026 · Research for the first on-device feature. Reference: Math Solver AI 1.0.0 (1), Android package com.dcodax.mathsolver.ai on the Samsung SM-G998B. Rebuild: com.dcodax.aimathsolver. The original Calculator opens with Scientific and Converter tabs. The rebuild has Basic and Scientific modes and a separate Converter screen. The reference opened in DEG during this returning session.

## What the reference actually offers

| Area | Reference controls or behavior | Rebuild today |
|---|---|---|
| Entry and editing | Digits, decimal point, sign, four arithmetic operators, percent, AC, paired parentheses, left/right cursor keys, equals, history. Fraction, exponent, radical and log-base slots are visually distinct. | Flat string with appended keys and trailing delete. Number/operator entry, basic precedence, parentheses, chaining and local history work. |
| Angles and functions | DEG/RAD toggle, sin/cos/tan, inverse functions via a press-and-hold menu, π, e, ln, base-10 log, editable-base log and absolute value. | One extra row for sin/cos/tan/π. Radian-only trig with a contextual hint. |
| Powers and roots | Arbitrary power, square with cube on long press, square root, cube root, indexed root, and a key marked with a degree symbol. The degree key's editing semantics remain to be checked. | These key families are missing from the scientific keypad. |
| Discrete math and display | Factorial, combinations, permutations, fraction template and S↔D. | Double-valued results formatted to 12 significant digits. No exact fraction model or combinations/permutations controls. |
| History and explanations | Earlier walkthrough recorded a real history row, Show steps entering the offline solver state, and Back restoring the calculation. | Stores up to 80 deduplicated expressions in preferences. The initial calculation and empty-history examples come from study fixtures. Evaluation produces an arithmetic operation trace. Production history should start empty on a fresh install and preserve the entered expression, mode and result representation. |

[Reference keypad](evidence/2026-12-01-calculator/calc.png) · [Inverse sine](evidence/2026-12-01-calculator/sin-menu.png) · [Square/cube menu](evidence/2026-12-01-calculator/power-menu.png) · [Radian mode](evidence/2026-12-01-calculator/angle.png) · [Earlier walkthrough](case.md)

| Handset input | Observed result | Decision it exposes |
|---|---|---|
| 5 nCr 2 | 10 | The keyboard needs a two-operand combination operator. |
| Fraction template, 1 over 3, equals, S↔D | Stacked 1/3, then 0.3 with a repeating bar | Preserve the exact value across display changes. Recalculating from a rounded decimal loses information. |
| DEG, sin(30) | 0.5 | Angle mode belongs to the calculation and its history entry. Inverse trig must convert the output back into the selected unit. |
| 200 + 10% | 200.1 | The reference interprets postfix percent as division by 100. A retail-style percent calculation would give 220. Proposed default for this app is reference parity. |

[Combination](evidence/2026-12-01-calculator/combinations.png) · [Fraction](evidence/2026-12-01-calculator/fraction.png) · [Recurring decimal](evidence/2026-12-01-calculator/decimal.png) · [Degree calculation](evidence/2026-12-01-calculator/trig.png) · [Percent](evidence/2026-12-01-calculator/percent.png)

## Package decision

A short scratch Dart program compared the real evaluator in math_expressions 3.2.0 and the string evaluator in dendrocas 0.1.0. A separate scratch copy of the app manifest and lockfile resolved math_expressions 3.2.0 and rational 2.2.3 together with the existing Flutter dependencies. No app build size or on-device latency measurement was made for these packages.

| Candidate | Finding | Recommendation |
|---|---|---|
| math_expressions 3.2.0, MIT | With implicit multiplication enabled and traditional math definitions enabled, evaluated precedence, factorial, indexed roots, arbitrary-base logs and inverse sine. Requires its own spellings, e.g. nrt(3,27) and arcsin(0.5). RealEvaluator produces floating-point output. | Preferred evaluator candidate behind a typed adapter. Normalize keys in one place. Add explicit domain and non-finite-result handling. [Package](https://pub.dev/packages/math_expressions) · [Changes](https://pub.dev/packages/math_expressions/changelog) |
| rational 2.2.3, Apache-2.0 | In the probe, 1/3 + 1/6 produced 1/2. Decimal strings 0.1 + 0.2 produced 3/10. | Candidate for the exact numeric path. Preserve literals and fraction operands from entry. Repeating-decimal formatting and output limits remain product work. [Package](https://pub.dev/packages/rational) |
| dendrocas 0.1.0 | Tested precedence and implicit multiplication successfully. Its string interface rejected the tested factorial and two-argument log spellings. Provides a symbolic tree and differentiation, and uses double constants. The older function_tree is discontinued. | Keep for later symbolic research. It offers less immediate coverage of the verified keypad in this probe. [dendrocas](https://pub.dev/packages/dendrocas) · [function_tree](https://pub.dev/packages/function_tree) |
| math_keyboard | Provides a typeset math field, editable structures, themed keys and accessibility support. Documentation review only. | Candidate for the input surface if slot navigation, our custom controls and screen-reader editing fit. Evaluate independently of the numeric engine. [Publisher documentation](https://pub.dev/packages/math_keyboard) |

Both numeric engines produced 512 for 2^3^2 and −4 for −2^2. Neither accepted the reference strings “5 nCr 2” or “200+10%” directly. Even with the correct nrt spelling, the real evaluator returned NaN for the cube root of −8, where the real answer is −2. These cases need explicit handling. No single package established full parity. [Raw results, columns are math_expressions then dendrocas](evidence/2026-12-01-calculator/engine-results.txt)

Apple's Scientific Calculator uses an extra function layer and a visible angle-mode indication. This supports grouping secondary functions while keeping mode visible. The reference's long-press menus need a discoverable and accessible alternative. Hyperbolic functions and memory registers are possible extensions; the observed reference keypad establishes the first scope. [Apple Scientific Calculator guide](https://support.apple.com/en-kg/guide/iphone/iphb977c4c0e/ios)

## Suggested boundary for discussion

Ova's ova_core owns deterministic domain work. Its ova_local_backend owns in-process storage and exposes LocalOvaApi and LocalOvaTransport. The Flutter feature repository calls that transport. Apply the same ownership principle to Calculator. The package names and storage choice remain open for the owner's implementation suggestions.

| Owner | Suggested responsibility |
|---|---|
| Flutter feature | Approved keypad layout, gestures, visible cursor, accessible controls, localization and rendering typed results. |
| Pure Dart math core | Structured expression and slot transitions, canonical operators, DEG/RAD, exact versus approximate results, combinations, percent policy, typed errors and supported local steps. One evaluation path for keypad and restored expressions. |
| Local API and persistence | Evaluate a request, record an accepted result, list and restore history. Keep existing history readable and persist angle mode and display choice for new entries. Reuse the existing storage unless a real requirement warrants migration. |

Example contract: evaluate(expression, angleMode) returns an exact or approximate result, or an actionable error. Changing fraction/decimal display formats the stored result. A local request is an in-process Dart call. The screen can use it without networking or framework-specific math logic.

## First practical slice and open decisions

1. Agree on reference parity for DEG/RAD, postfix percent, exact fractions, editable templates and history. Keep Basic mode as a product decision. Confirm which local explanations are promised.
2. Run one vertical slice with real input: insert 1/3 + 1/6 using slots, correct a denominator with the cursor, evaluate to 1/2, switch to 0.5, reopen from history after relaunch and restore editing position according to the chosen policy.
3. Extend by function family. Acceptance examples include 5 nCr 2 = 10, 5 nPr 2 = 20, 0! = 1, sin(30°) = 0.5, inverse sine of 0.5 = 30° in DEG, cube root of −8 = −2, and an actionable error for tan(90°) in DEG. Bound huge factorials, nesting and recurring-decimal output.
4. Reference behavior still open: cursor traversal and deletion inside nested slots, the degree-symbol key, repeated equals, incomplete input, history restore across angle changes and domain-error copy. These are comparison tasks before claiming parity. Converter gets its own review next.
