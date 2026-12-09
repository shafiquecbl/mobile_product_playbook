# Activity history design study

4 December 2026. The six-panel board shows two appearances of the same list, a per-item decision, two empty conditions and a 200% text confirmation. The interactive specimen runs from a local file with no server or network. Use the controls outside the phone to switch state, appearance or text size. [Board](board.png) · [Interactive study](index.html) · [Review guide](../usage-guide.md)

## Basis and fixture

The Samsung captures supply the seven fully visible records, their order under Today, row hierarchy, distinct tool icons and the single-item dialog. App source supplies the History and Saved filter, trimmed case-insensitive title search, the meaning of each empty state, English recovery labels, record-specific deletion and Undo. For the summary badge this study uses the current source's lavender in light mode and muted violet in dark mode. The earlier Samsung capture shows a teal summary badge. [Populated capture](../../../../cases/first-app/evidence/2026-12-02/history-tool-colors.png) · [Confirmation capture](../../../../cases/first-app/evidence/2026-12-02/history-delete-confirm.png)

The fixture marks “2x + 3 = 11” as saved to exercise removal from both collections. Its saved flag, the “calculus” query and the zero-record starting state are demo inputs. Profile, item detail and question entry provide minimal destination previews so the return path can be exercised. The local demo keeps Undo available until the next deletion or reset. The app's snackbar uses eight seconds with persistence for accessible navigation.

Source files in the current app checkout:

- [History screen](</Volumes/Data/Work/Dcodax/products/ai_math_solver/lib/features/profile/presentation/view/activity_history.dart>) · [Row actions](</Volumes/Data/Work/Dcodax/products/ai_math_solver/lib/features/activity/presentation/widgets/history_activity_row.dart>) · [Tool badge mapping](</Volumes/Data/Work/Dcodax/products/ai_math_solver/lib/features/study_tools/data/enum/study_tool.dart>)
- [Grouped row composition](</Volumes/Data/Work/Dcodax/products/ai_math_solver/lib/features/activity/presentation/widgets/activity_list_tile.dart>) · [English copy](</Volumes/Data/Work/Dcodax/products/ai_math_solver/assets/languages/en.json>) · [Empty state](</Volumes/Data/Work/Dcodax/products/ai_math_solver/lib/core/widgets/state/app_state_widgets.dart>) · [Confirmation](</Volumes/Data/Work/Dcodax/products/ai_math_solver/lib/core/widgets/feedback/confirmation_dialog.dart>)

## Composition

The page header uses Poppins 22/1.24 medium. The day heading uses 16/1.45 medium. Each record uses Georgia 17/1.33 and metadata uses Poppins 14/1.45. All rows have a 16 px radius and a common flat card surface. Each has a 36 px circular tool symbol, a 12 px text gap and a separate 48 px action target. The page inset is 16 px. Titles and metadata wrap on one text edge. A native browser button with a pressed state, a tinted fill and an underline identifies the selected collection. The underline and 36 px badge are specimen decisions.

The empty illustrations are reduced copies of the app's history, saved, search and clear-history WebP artwork. Each image has an empty alt attribute because adjacent text supplies its full task meaning. SVG line symbols are local approximations of app icons. The bundled Latin Poppins subset uses the package font, with Arial as a fallback. Georgia falls back to the system serif. [Package role values](../../../../../packages/material_theme/lib/src/foundations/color_scheme.dart) · [Font license](assets/OFL.txt)

## Observed browser checks

Chrome 158.0.8127.108 on macOS, opened via a file URL. The same flow passed in light and dark at 390 × 660 and 320 × 460 CSS px with default text, and at 320 × 460 with 200% root-font scaling. The 460 px height exercises reduced space. Native IME, TalkBack, persistence, deletion failure and Android text scaling require the app on a device.

| Check | Observed result |
|---|---|
| Search and recovery | “  bEaD ” found one title. “calculus” presented No matching items. Tab from the field reached its clear icon and then Clear search. Enter restored all seven entries and returned focus to the field. |
| Hierarchy and tools | Across seven rows, every title had the same x-coordinate, both appearances used one card background per list and all trailing controls measured at least 48 × 48 CSS px. The page and dialog stayed within the available width, including at 200%. |
| Modal keyboard behavior | Enter from the named delete button opened the dialog on Cancel. Forward and reverse Tab cycled through both buttons. Escape and Cancel returned focus to the exact triggering delete button. |
| Destructive scope and undo | Delete item reduced History from seven to six and made Saved empty. Undo in Saved restored the record, focused its row and returned the original count in History. Opening and returning from the row restored focus to it. |
| Genuinely empty | Confirming Clear all hid the query field and focused Type a question. Enter opened the editor preview and focused its input. Escape returned to the originating action. |
| Equal action geometry | At 390 px each dialog button measured 149 × 52. At 320 px each measured 114 × 52. With 200% text they stacked, each 236 × 59.2. |
| Final image | Exported all six panels at 1280 × 1549 px, inspected both rows and checked pixel variation inside each frame. Both buttons are visible in the enlarged confirmation panel. |

Selected WCAG relative-luminance ratios from computed browser colors, reported as light / dark:

| Pair | Light | Dark |
|---|---:|---:|
| Title / card | 17.92 | 15.18 |
| Metadata / card | 6.80 | 8.00 |
| Clear all / page | 5.92 | 14.24 |
| Selected text / tinted fill | 11.54 | 10.74 |
| Lowest of five tool icon / badge pairs | 13.54 | 9.68 |
| Cancel text / fill | 16.59 | 17.75 |
| Delete item text / fill | 7.93 | 7.72 |
| First activity action text / fill | 13.54 | 13.54 |

From this directory run `uv run --with playwright --with pillow python verify.py` with Google Chrome installed to replay the six test conditions and regenerate the board. [Verification script](verify.py)
