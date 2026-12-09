# Mobile design usage guide

Inspect the approved screen alongside this guide. The task, hierarchy, control choice, state, recovery and verification rules travel across visual directions. The table and numeric Original examples describe the project’s approved Material preset. When a brief selects another visual family, derive its actual palette, type, surfaces and shapes from the selected reference and record the mapping. Begin with the person's task, the information they need to decide, and the one action that commits their choice. Group the controls for that decision in reading order. Use meaningful existing content. A new product can choose a different composition for its task.

| Role | Original light | Original dark | Use |
|---|---|---|---|
| Page / card | #F6F6F7 / #FFFFFF | #151917 / #222724 | Place closely related information on one flat card. Zero elevation. Keep the page edge aligned with section starts. |
| Text / secondary text | #141816 / #555D57 | #FFFFFF / #B7BEB8 | Main information first. Use secondary ink for supporting detail; keep meaningful labels readable. |
| Primary fill / ink | #CEF391 / #142011 | #CEF391 / #142011 | One prominent commit or continue action per state. Pair its label and icon with the same ink. |
| Selected row fill / ink | #EAF8D6 / #273622 | #2D3826 / #E4F5D4 | In a list of mutually exclusive choices show the selected control, label and visible mark together. Use the existing component treatment for standalone chips. |
| Field error | #9D3228 | #FFB4AB | Pair with a specific explanation and recovery adjacent to the problem. Selection, validation and completion have different meanings. |

Use Poppins when available. Use the whole text role. A compact page or app-bar title can use titleLarge (22, medium, 1.24 line height); a large introductory headline can use headlineLarge (32, regular, 1.14). A row title can use titleMedium (16, 1.45); bodyLarge is 16 with 1.45 leading, bodyMedium is 14, and labelLarge is 16, medium, 1.35 for prominent controls. Match the existing title style across rows with the same job. Give metadata room to wrap. At large text let long controls stack, and allow scrolling through the action.

Start with 16 logical pixels at the page edges, 12 within a content group and 16 between groups. Adjust for the reference and content hierarchy. Original cards use 16-radius corners, dialogs use 30, and filled actions have capsule ends and a 52 minimum height. Give compact edge icons a 48 touch target, with the glyph visually aligned to the content. Circular shapes indicate round affordances; the page itself needs no frame or ornamental elevation.

Use FilledButton for the one main commitment. Use a tonal secondary action for a visible alternative and equally sized actions in a confirmation dialog. Use one familiar symbol per operation across screens; include a label or accessible name. Use a check, text or position as well as color to convey state. Keep decoration out of the task when the reference and content need no illustration.

Show acknowledged changes where they occur. While saving, keep the action stable, announce progress and prevent duplicate submission. On failure preserve entered choices and offer the shortest useful recovery. Show success only after the action succeeds. A filtered list with no matches offers to reset the query; an entirely empty collection explains how to add a first item. Confirm consequential deletion, identify what is affected and restore focus on dismissal. Where undo is available, expose it.

For a preview of an existing component, inspect its approved gallery example in the relevant states and reproduce the face as well as the row around it. In an HTML specimen explicitly map the Flutter geometry and color roles. Compare selected and idle controls in both modes before capturing the board.

Before handoff exercise the task by keyboard, check accessible control names and focus order, and try long content and 200% text on a narrow phone. Check foreground/background pairs in both modes, normal text at least 4.5:1. Keep reduced-motion transitions brief or immediate without losing feedback. Report which checks were performed and what requires a device.
