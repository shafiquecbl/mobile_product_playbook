# Material gallery preset review

Captured on 7 December 2026 with Flutter 3.50.1. Each appearance includes nine full-length group renders and 39 separately exercised states. The group renders cover 134 constructor examples representing all 131 Material widgets in this gallery's registry. A single example can demonstrate several related constructors.

| Appearance | Group and constructor inventory | Open and changed states |
| --- | --- | --- |
| Outlined light | [Groups](outlined-light/groups.json) | [States](outlined-light/states.json) |
| Outlined dark | [Groups](outlined-dark/groups.json) | [States](outlined-dark/states.json) |
| Tonal light | [Groups](tonal-light/groups.json) | [States](tonal-light/states.json) |
| Tonal dark | [Groups](tonal-dark/groups.json) | [States](tonal-dark/states.json) |

All button constructors were activated. Selection and action chips were checked for their callback or toggled state in each appearance.

Each group manifest names its PNG. Each state name maps to `states/<name>.png` under the same appearance. The state images capture real Flutter layers after taps, text input, dragging, refresh or route changes. They include each dropdown family, nested menus, selected options, search suggestions/results/empty state, focused validation, modal surfaces, drawer, date and time pickers, selection controls, table sorting and pagination, and an editing toolbar action.

The harness mounts the grouped gallery's actual sample widgets with the package theme on a 402 dp wide surface. Group images show the complete content height. State images use an 874 dp tall viewport and isolate the selected specimen so its open overlay is easy to see. They load the gallery's bundled Poppins weights, icon font and grid image. These are Flutter widget-test renders. The separate Folio review covers the running app on the simulator.

## Reproduce

Run from `examples/flutter_widget_gallery` using the SDK in `.fvmrc`. Omit the environment variable for an assertion-only run.

```sh
PRESET_REVIEW_DIR="$PWD/../../.agent/research/design-program/evidence/preset-gallery" \
  fvm flutter test --no-pub test/preset_gallery_matrix_test.dart
```
