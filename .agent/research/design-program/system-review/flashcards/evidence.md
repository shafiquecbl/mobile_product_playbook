# Flashcards creation · visual system review

**Decision, 4 December 2026.** Keep Poppins 16/500 for Source, Format and Number of cards. At the same phone width, switching only those labels to 22 px adds about 26 px before the count controls and makes all three headings larger than the primary action. The quieter current scale gives the two illustrated choices more attention. This is a design judgment from matched renders. User preference and completion speed are unmeasured. [State board](board.png) · [Matched type comparison](typography.png)

## Benchmark and source

The approved editor shows **Topic**, the single line “Quadratic equations,” illustrated Flashcards and Summary choices and a lime Generate flashcards pill. The approved next screen shows the quadratic graph, “What is a root?” and Show answer. The creation UI has since gained a **Text** source, a persistent input label and Auto/Custom with a 1–8 stepper. The current deck renders generated question and answer text. The approved graph belongs to the historical review screen. [Approved creation](../../../../cases/first-app/app-design/approval/18-create-study-material.png) · [Approved deck](../../../../cases/first-app/app-design/approval/19-flashcards.png) · [Native count trial](</Volumes/Data/Work/Dcodax/products/ai_math_solver/docs/design/app-review/flashcard-count-trial.png>) · [Current deck widget](</Volumes/Data/Work/Dcodax/products/ai_math_solver/lib/features/study_tools/presentation/widgets/flashcard_deck.dart>)

The board uses Text, Photo and Website, then the source panel, Format, Number of cards and the anchored Generate flashcards action. Both themes use the same quadratic-equations notes and Custom 5. Production defaults to Auto and remembers the last custom value, initially 4. The populated fixture deliberately starts with a chosen count. Website can redirect to Paste notes. Gallery/Camera in the local specimen use the browser's file chooser. Photo capture, preview and AI generation require the app. [Creation logic and geometry](</Volumes/Data/Work/Dcodax/products/ai_math_solver/lib/features/study_tools/presentation/view/create_study_material.dart>) · [Copy and error strings](</Volumes/Data/Work/Dcodax/products/ai_math_solver/assets/languages/en.json>) · [Photo workflow](</Volumes/Data/Work/Dcodax/products/ai_math_solver/lib/features/study_tools/presentation/widgets/study_photo_input.dart>)

## Applied roles

| Role | Light | Dark | Use |
|---|---|---|---|
| Page / card | #F6F6F7 / #FFFFFF | #151917 / #222724 | Flat 16 px cards on the page surface |
| Text / supporting | #141816 / #555D57 | #FFFFFF / #B7BEB8 | Poppins 16/600 toolbar, 16/500 section, 14/500 format, 16/400 input, 12/400 floating label |
| Selected source fill / outline | #EAF8D6 / #47682D | #2D3826 / #CEF391 | 14 px corner, icon and text |
| Main action / ink | #CEF391 / #142011 | Same | 52 px minimum pill, 16/500. Selected count/format use a dark tick on the same lime |
| Focus / action focus | #47682D / #142011 | #CEF391 / #142011 | Proposed 3 px inset keyboard ring. The action uses its dark foreground ring in both themes |
| Error | #AF2923 | #FFB4AB | Explicit browser specimen error ink. Flutter resolves its error role from its seeded Material scheme |

The artwork and subset Poppins 400/500/600 files are packaged locally. Format illustrations are decorative because each button exposes its name and selection. The outline SVGs approximate the app’s HugeIcons. Spacing uses a 16 px content inset, 8 px option gaps, at least 48 px hit targets and a separated footer. Proposed 2× behavior stacks the three source buttons and two format choices and lets the centered toolbar title wrap. Flutter currently uses rows and a one-line toolbar. [Palette](</Volumes/Data/Work/Dcodax/products/ai_math_solver/lib/core/design/colors.dart>) · [Dark theme](</Volumes/Data/Work/Dcodax/products/ai_math_solver/lib/core/theme/dark_theme.dart>) · [Type roles](</Volumes/Data/Work/Dcodax/products/ai_math_solver/lib/core/theme/src/text_theme.dart>) · [Format card](</Volumes/Data/Work/Dcodax/products/ai_math_solver/lib/features/study_tools/presentation/widgets/study_tool_card.dart>) · [Toolbar](</Volumes/Data/Work/Dcodax/products/ai_math_solver/lib/core/widgets/layout/app_page_bar.dart>) · [Poppins license](assets/OFL.txt)

## Checks

| Condition | Observed result |
|---|---|
| Light/dark match | Board viewed after rendering. Both show the same stored notes, choice, count and action. Actual format artwork remains legible on dark cards. |
| Keyboard retry at 320 × 640, 200% type | Enter on Generate exposed the simulated “Creating your flashcards…” and “Saving to History…” status through a polite live region in the DOM. Pending disabled Generate and made the form inert. A second Enter during pending left the same request in progress. The footer rectangle stayed identical during both statuses. Focus landed on Show answer. Back restored the notes and count. Screen-reader speech awaits native verification. |
| Website fallback | With a valid URL, Generate exposed “Paste the article text to make cards from it.” Keyboard activation of Paste notes returned focus to the retained original text field. |
| Narrow / reduced working height | No document or form horizontal overflow at 320, 360 or 390 px, including the 320 px 2× case. Normal-scale buttons measured at least 48 × 48 px. At a simulated 320 × 340 viewport the footer stayed inside the visible height and was focusable. A real mobile keyboard requires device testing. |
| Count bounds | Auto hid the stepper. Custom restored it. At 1, Fewer cards disabled. At 8, More cards disabled. |
| Text contrast, calculated from opaque sRGB | Light/dark body on card 17.92/15.18. Supporting text 6.80/8.00. Primary text on lime 13.54. Error on page 6.14/10.45. |
| State and focus contrast | Source outline against selected fill 5.75/9.88. Focus against a card 6.39/12.18. Action focus against lime 13.54. Selected format/count also show a visible check. |

**Replay.** Open [index.html](index.html) locally, keeping its assets folder alongside it. Use `?view=type` for the paired type board. Use `?single=0`, `?single=1` or `?single=2` for isolated light, dark or 2× screens. The original sample notes support a controlled first timeout and a successful retry to a one-card review preview. The 2× sample starts at the timeout. This fixture makes no AI requests or database writes. From this folder, `uv run --with playwright --with pillow python verify.py` renders both boards using installed Chrome and exercises the interaction checks. [Verification script](verify.py)

**Device handoff.** Android QA should repeat the 320 px equivalent width with maximum system type, a live IME and TalkBack, then verify announcement order, focus restoration and toolbar/format reflow. The browser exercise establishes the proposed behavior. Flutter parity and a native generation retry remain open.
