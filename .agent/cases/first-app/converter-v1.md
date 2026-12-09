# Math Solver AI · Offline Converter v1

**Status · Implemented and run on Samsung, 1 December 2026.** A learner can enter a signed decimal, choose two units of the same quantity, see the live result and reverse the exchange without losing their original value. All 9 categories, 50 units and 266 distinct directed same-category conversions work offline. [Reference inventory, package comparison and standards](converter-research.md)

## Catalog contract

Each identifier below is a stable, globally unique UnitId. Expose category order and unit order as listed. The base column describes the internal calculation. The picker uses translated names and reference symbols with three clarifications: label the four US liquid units explicitly even in the closed selector, label the mass ounce as a mass unit in its accessible name, and display standard gravity as g₀. Category IDs are the lower-case names below. Preserve the familiar Weight wording as a translation alias for Mass if search is later added.

| Category | Units and exact base value of one unit, in picker order | Base | Starting pair |
|---|---|---|---|
| Length | mm .001 · cm .01 · m 1 · km 1000 · in .0254 · ft .3048 · yd .9144 · mi 1609.344 | m | cm → m |
| Area | mm2 .000001 · cm2 .0001 · m2 1 · ha 10000 · km2 1000000 · in2 .00064516 · ft2 .09290304 · acre 4046.8564224 | m² | m² → ft² |
| Volume | ml .001 · l 1 · cm3 .001 · m3 1000 · usFlOz G/128 · usPt G/8 · usQt G/4 · usGal G, where G = 3.785411784 | L | L → mL |
| Speed | mps 1 · kmh 1/3.6 · mph .44704 · fps .3048 · kn 1852/3600 | m/s | km/h → m/s |
| Mass | mg .000001 · g .001 · kg 1 · t 1000 · oz .45359237/16 · lb .45359237 | kg | kg → lb |
| Time | ms .001 · s 1 · min 60 · h 3600 · day 86400 · week 604800 | s | h → min |
| Temperature | c → x + 273.15 · f → (x − 32) × 5/9 + 273.15 · k → x | K | °C → °F |
| Angle | deg 1/360 · rad 1/(2π) · grad 1/400 | turn | ° → rad |
| Acceleration | mps2 1 · g0 9.80665 · fps2 .3048 | m/s² | g₀ → m/s² |

Apply the source transform into its base and the inverse destination transform exactly once. Temperature means an absolute everyday thermodynamic reading. Reject inputs whose exact base temperature is below 0 K. Other categories accept signed input for worksheet arithmetic. A calendar month, time zone, temperature interval, Imperial or dry measure, currency rate and cross-dimensional formula have no v1 interpretation. Do not infer a unit from a symbol such as g or oz.

## Public Dart contract

Expose one pure Dart package named **converter_core**. Flutter owns translated strings, rendering, focus, cursor/selection, navigation, the unit sheet and animation. The package owns catalog membership, default pairs, parsing, validation, numeric precision, result strings and atomic swaps. No network, platform plugin, storage, Flutter, GetX or calculator_core dependency. Keep rational and π evaluation private.

The following signatures describe the public surface in contract notation.

```dart
ConverterCatalog get converterCatalog;
List<CategoryInfo> ConverterCatalog.categories;        // immutable, ordered
List<UnitInfo> ConverterCatalog.units(CategoryId id);  // immutable, ordered

ConverterSession.open({required NumberProfile numbers});
ConverterState get ConverterSession.state;
ConverterState ConverterSession.edit(String draft);
ConverterState ConverterSession.selectCategory(CategoryId id);
ConverterState ConverterSession.selectUnit(UnitSlot slot, UnitId id);
ConverterState ConverterSession.swap();
ConverterState ConverterSession.clear();
ConverterState ConverterSession.setNumberProfile(NumberProfile numbers);
```

- CategoryInfo contains id and default source/target IDs. UnitInfo contains id, categoryId and displaySymbol. Flutter keys its localized names and accessibility labels by stable ID. UnitSlot is source or target. NumberProfile is english or arabic for v1.
- ConverterState is an immutable snapshot with categoryId, sourceId, targetId, draft, status, resultText, resultIsRounded, canSwap and optional issue. Status is empty, editing, ready or invalid. resultText and resultIsRounded are present only for ready. Issue codes are invalidNumber, inputLimit, belowAbsoluteZero and incompatibleUnit. An incompatible selection returns the previous values with a transient issue and clears that issue on the next valid operation. Enums prevent unknown IDs at this API boundary.
- Calls are synchronous. The returned snapshot is also the new session.state. UI sends a complete draft on type/paste/delete, passes user selections and renders the snapshot. It never parses a number, selects a fallback unit, calculates a factor or feeds a formatted result back into the engine. Sessions are independent and expire when their owning screen is disposed.

## Interaction and numerical decisions

| Event | Required behavior |
|---|---|
| Open / clear | Start with cm → m and an empty editable field with a visible 0 hint. The old 150 cm example is a test fixture. An explicitly typed 0 is valid and shows a real result. Clear empties the input, clears issues and keeps the pair. |
| Draft editing | Trim outer whitespace on evaluation, keep the typed draft. Accept ASCII, Arabic-Indic and Eastern Arabic-Indic digits, a leading plus/minus (including Unicode minus), and one decimal marker, period or Arabic decimal separator. Accept decimal exponents with ASCII e/E and a signed integer exponent. Treat an isolated sign, decimal marker, or unfinished exponent as editing. A trailing marker following digits is valid. Reject grouping separators, ambiguous commas, internal spaces, expressions, NaN, and infinity. Limit raw input to 128 Unicode scalars and absolute explicit exponent to 99 before allocating powers. Invalid input clears the old result and remains editable. |
| Unit or category change | A category switch keeps the draft and installs the new default pair atomically. Selecting the current category is a no-op. Selecting one unit in the current category keeps the typed number and recomputes. Allow the same unit at both ends as a valid identity, including the temperature-domain check. A foreign-category unit leaves the selection intact. Dismissing a picker sends no command. |
| Swap | When ready, exchange units **and quantities** together. Retain the underlying value and both representations. Two swaps without edits restore the original raw draft, including trailing zeros. An edit replaces that underlying value with what the user actually typed. Swapping empty fields exchanges only units. Disable swap during incomplete or invalid input. Repeated taps must work independently of the animation clock. Preserve text focus and honor reduced motion. |
| Numeric result | Use exact rationals for decimal inputs, linear factors and affine offsets. Degrees ↔ gradians remain exact. Preserve the exact quantity for swaps involving radians, e.g. via rational coefficients and unevaluated powers of π until formatting. Zero converts exactly. For a decimal involving π use enough guard digits for the displayed precision. |
| Display | Up to 12 significant digits, nearest with ties to even, strip insignificant trailing zeros, and normalize negative zero. Use scientific notation for nonzero magnitudes below 10⁻⁶ or at least 10¹² (apply thresholds after rounding). Mark non-exact displayed values with resultIsRounded so Flutter can show ≈. Editable swapped output contains a localized numeric literal, with a scientific exponent when needed, and never includes ≈ or the unit. |
| Language change | Localize output digits and decimal marker. Re-express a ready input without changing its value, precision or stored swap provenance. Preserve incomplete/invalid drafts for correction. Keep typed precision and update accessible labels. Keep From/To unit selectors beside their headings, with wrapping at large type and stable swap motion in RTL. |

## Acceptance examples for implementation

| Check | Expected |
|---|---|
| Length, area | 150 cm → 1.5 m; 1 ft² → 0.09290304 m²; 1 acre → 4046.8564224 m² |
| Volume | 1 US gallon → 3.785411784 L; 1 US fl oz → 29.5735295625 mL; 1 cm³ → 1 mL |
| Speed, mass, duration | 1 kn → exactly 1852/3600 m/s internally, display ≈ 0.514444444444; 1 lb → 0.45359237 kg; 2 weeks → 1209600 s |
| Temperature | 32 °F → 0 °C; −40 °C → −40 °F; −459.67 °F → 0 K; −273.151 °C → belowAbsoluteZero |
| Angle, acceleration | 200 grad → 180° exactly; 180° → ≈ 3.14159265359 rad; 0 rad → 0° exactly; 1 g₀ → 9.80665 m/s² |
| Draft and errors | Empty → empty; “−” → editing; “1e” → editing; “1e100” → inputLimit; “1,234” → invalidNumber; “١٫٥” m → “١٥٠” cm under Arabic profile. No stale answer during an error. |
| Swap and selection | Start with “1.00” kn → m/s. Two rapid swaps restore “1.00” kn. Swap once, edit the rounded value, then convert using the edit. Switch categories with a nonzero draft. Reject a mass unit passed to Length without losing the previous result. Dismiss the sheet without changing the pair. |
| UI integration | Open from Study Tools with networking off. Large text wraps unit selectors without clipping US qualifiers. Check sign entry, deletion, error recovery, keyboard focus, RTL, screen-reader announcement of approximate results and reduced-motion swap. |

**Release checks.** Enumerate all 266 distinct directed pairs and 50 identity cases with a legal representative input. Check reversibility, zero including temperature offsets, exact vs rounded output and independent category fixtures above. Compare numerical results with standards-derived expectations independently of the production catalog. Run package tests without Flutter, then check the integrated picker and reversals on Samsung. The package passed the independent pair, identity, swap, precision and input checks. The Study Tools widget suite passed. The installed Samsung release was exercised through Tools → Converter, including 32 °F → 0 °C and a reverse swap.
