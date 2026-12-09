# Math Solver AI · Converter research

**1 December 2026. Decision:** Ship a deterministic, offline converter covering the installed reference’s nine physical quantities. Give the Flutter screen one synchronous session API. The [v1 specification](converter-v1.md) freezes the catalog, numerical rules, interaction contract and release checks.

## What the reference actually offers

On the Samsung Galaxy S21 Ultra, opened the original Android package `com.dcodax.mathsolver.ai` through Home → Calculator → Converter. Opened the unit sheet, scrolled the category strip, and captured each category. The table reproduces the labels and order in the selector. All 50 unit names also matched the reference APK’s bundled English labels. The installed app and the new Flutter app have different package IDs. [Opening screen](evidence/2026-12-01-converter/entry.png) · [Machine-readable inventory with reference label keys](evidence/2026-12-01-converter/inventory.json)

| Reference category | Units in displayed order | Capture |
|---|---|---|
| Length · 8 | mm, cm, m, km, in, ft, yd, mi | [Length](evidence/2026-12-01-converter/picker-length.png) |
| Area · 8 | mm², cm², m², ha, km², in², ft², acre | [Area](evidence/2026-12-01-converter/picker-area.png) |
| Volume · 8 | mL, L, cm³, m³, US fluid ounce, US pint, US quart, US gallon | [Volume](evidence/2026-12-01-converter/picker-volume.png) |
| Speed · 5 | m/s, km/h, mph, ft/s, knot | [Speed](evidence/2026-12-01-converter/picker-speed.png) |
| Weight · 6 | mg, g, kg, tonne, oz, lb | [Weight](evidence/2026-12-01-converter/picker-weight.png) |
| Time · 6 | ms, s, min, h, day, week | [Time](evidence/2026-12-01-converter/picker-time.png) |
| Temperature · 3 | °C, °F, K | [Temperature](evidence/2026-12-01-converter/picker-temperature.png) |
| Angle · 3 | degree, radian, gradian | [Angle](evidence/2026-12-01-converter/picker-angle.png) |
| Acceleration · 3 | m/s², standard gravity (g), ft/s² | [Acceleration](evidence/2026-12-01-converter/picker-acceleration.png) |

The reference opened at 0 cm → 0 m. Typing updates the result directly. Selecting a source from another category kept the entered number and replaced the incompatible destination. The keypad offers sign, decimal, delete, clear and swap. Three direct checks gave **32 °F → 0 °C**, **1 US gal → 3.785411784 L**, and **1 standard gravity → 9.80665 m/s²**. Swapping the last example kept the numeral 1 and displayed **1 m/s² → 0.1019716213 g**. These are observations of those paths. They do not establish the precision of every pair. [Device readouts](evidence/2026-12-01-converter/behaviors.json) · [US gallon result](evidence/2026-12-01-converter/gallon-result.png)

The reference also returned **−274.15 °C for −1 K**. Android Back dismissed the picker and preserved that input and result. Our school converter will keep the draft editable and explain the absolute-zero boundary. [Negative kelvin on the reference](evidence/2026-12-01-converter/negative-kelvin.png)

## Gap in our app

Reviewed the Flutter app’s `conversion_unit.dart`, `unit_converter.dart` and existing converter widget checks in `study_tools_test.dart`. The current enum contains 5 length, 3 mass and 3 time units. Six categories and 39 units are missing. The screen seeds 150 cm → 1.5 m, handles Arabic digits, and animates an exchange of the **two quantities**. Category changes preserve the numeral. The current swap copies the formatted output back into the input. The enum’s multiplier alone cannot represent °F/°C/K offsets, and its public conversion method accepts units from different groups. Keep the approved interaction and fix both numerical issues at the package boundary.

## Standards and package selection

| Question | Finding and decision | Primary source |
|---|---|---|
| Which quantities do the names describe? | Use Mass for kg and lb. Use standard gravity for a fixed acceleration. Show US liquid explicitly. A day is a fixed duration of 86,400 s. | [BIPM SI Brochure](https://www.bipm.org/en/publications/si-brochure) · [NIST factors by quantity](https://www.nist.gov/pml/special-publication-811/nist-guide-si-appendix-b-conversion-factors/nist-guide-si-appendix-b9) |
| Which customary factors are exact? | Use the international foot for lengths and squared units. Derive the US liquid gallon from 231 cubic inches and its subdivisions from exact ratios. Rounded printed tables are unsuitable as stored constants. | [NIST foot and acre](https://www.nist.gov/pml/us-surveyfoot/revised-unit-conversion-factors) · [NIST Handbook 44, Appendix C](https://www.nist.gov/system/files/documents/2024/01/14/NIST%20HB%2044%202024%20Appendix%20C%20General%20Tables%20of%20Units%20of%20Measurement.pdf) |
| What needs more than a multiplier? | Absolute temperature needs an offset. A temperature difference has a different rule. Angle conversion involving radians needs π. CLDR’s definitions independently corroborate the gallon, pound, knot, acre and temperature choices. | [NIST exact temperature equations](https://www.nist.gov/pml/owm/si-units-temperature) · [Unicode unit definitions](https://github.com/unicode-org/cldr/blob/main/common/supplemental/units.xml) |
| How should localized input work? | Keep unit identity separate from its translated label, and handle decimal markers and numbering systems explicitly. Accept a deliberately narrow input grammar rather than guessing the meaning of pasted separators. | [Unicode number formats and symbols](https://unicode.org/reports/tr35/tr35-numbers.html) |

Inspected the published source archives as well as the package manuals. A second search from the dimensional-arithmetic and exact-decimal perspectives identified two different alternatives to a ready-made conversion catalog.

| Candidate | Source-level finding | Decision |
|---|---|---|
| [units_converter 3.3.2](https://pub.dev/packages/units_converter/versions/3.3.2) | Named property classes, configurable formatting, a conversion tree for temperature and custom properties. The published property catalog lacks acceleration. Its public Unit.value is a nullable double. | Fastest basic converter. Still needs a custom acceleration property and a separate exact-value path for precision-preserving swaps. |
| [quantity 5.0.0](https://pub.dev/packages/quantity/versions/5.0.0) | Typed dimensions, derived acceleration units, absolute temperature and temperature intervals, arbitrary-precision number support and arithmetic on quantities. | Reconsider if formulas must combine quantities across dimensions. For this fixed picker we would still own the curated catalog, localized draft and swap contract. |
| [rational 2.2.3](https://pub.dev/packages/rational/versions/2.2.3) | Parses decimal strings into BigInt numerator/denominator pairs, including exponent handling. Our calculator package already uses it. No catalog or localization is bundled. | Choose as a **private dependency** of converter_core. Validate input bounds before parsing. Maintain one small, standards-backed catalog; evaluate the π case separately. No dependency between calculator_core and converter_core. |

Currency needs a rate source and timestamp. Pressure, energy and data size can work offline but introduce new choices or quantities with no reference requirement. The app's separate natural-language conversion prompt is a different entry task. None is required to complete the numeric picker. Reopen scope when there is a concrete worksheet or learner task the fixed converter cannot handle.
