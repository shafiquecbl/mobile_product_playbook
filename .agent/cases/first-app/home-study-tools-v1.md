# Home and Study Tools directory · v1

2 December 2026 · Scope finalized for the next Android implementation slice. A learner who knows the tool can open it from Home. Someone who remembers only the task can find it in Tools. Success for this slice is reaching the correct entry screen and returning to the starting context. Creating usable study material has its own acceptance criteria.

## What the reference actually did

Original Math Solver AI 1.0.0 (1), return visit on Samsung SM-G998B, English. These are operator observations. The earlier [search and source walkthrough](case.md) corroborates the Flashcards route. [Recorded device observations](evidence/2026-12-02-home-tools/observations.json)

| Probe | Observed result |
|---|---|
| Open Home | Scan a problem, six subject tiles, Ask anything and a Study tools section. The four study shortcuts were Quiz Me, Flashcards, Writing helper and Calculator. See all selected the Tools bottom tab with Practice initially selected. |
| Tap individual Home shortcuts | Quiz Me and Flashcards opened the same three source choices. Writing helper opened its editor with format and tone controls. Calculator opened Scientific with a Converter tab. |
| Browse | Practice showed Mock Test, Quiz Me, Flashcards and Interview Practice. Study included Calculator, Formula Sheet and Unit Converter. Writing included Writing helper, Grammar Fix and Summarize. Business included Meeting Summary and Translate. These are visible examples, not proof of the full server catalog. |
| Search outside the current category | With Business selected, uppercase `FLASH` returned Flashcards from Practice. Tapping it offered Enter a topic, Scan notes or photos and Import from a website, the same choices as the Home shortcut. Back retained the query and result. |
| Search by purpose and recover | `gist`, a word in Summarize's displayed subtitle, returned no results. `zzqx` also returned none. The screen offered Grammar Fix, Summarize and Quiz Me. Tapping suggested Quiz Me opened its source choices. Clear restored the Business list. |
| Credit boundary | The directory displayed “Each tool uses 1 credit” and the Calculator tile displayed “Free.” This run opened destinations without generating material or establishing a charge. |

## Release decisions

| Area | Included behavior |
|---|---|
| Home | Keep the approved Type, Camera and Gallery actions, one featured card and three study shortcuts (Flashcards, Quiz Me, Calculator). Keep both approved card variants: Study companion opens Tutor, Scan a worksheet opens the camera. Use the existing local variant/default offline. Tools is one tab away. Writing Helper stays in the directory. Recent entries link to their existing destination; history correctness belongs to its own review. |
| Browse | Use the approved horizontal shelves and per-category See all. Practice = Flashcards, Quiz Me, Mock Test. Study and write = Summary, Writing Helper. Calculate = Calculator, Converter. Each entry has a stable tool ID, a localized name and one short purpose. Home, shelf, category and search use the same destination for the same ID. |
| Search | Filter the complete installed catalog as the learner types. Match a case-insensitive, trimmed substring of the current language's name, purpose or category. Keep catalog order within each group and show a tool once. Whitespace-only restores browse. All seven tools are available in English and Arabic. No network request, credits or saved-subject dependency. |
| Search results and return | Display only matching entries. Show category See all in browse only, so it cannot silently expand a filtered result. With zero matches, preserve the query and offer a visible, accessible Clear search action; clearing restores the full shelves. Back from a tool restores the originating tab, query and list position. Keep browsing state when switching tabs within the session; a new process starts with an empty query. |
| Destination boundary | Calculator and Converter open the working on-device tools. Flashcards and Summary open source setup with the correct format. Quiz Me, Mock Test and Writing Helper open their respective entry screens. Any built-in exercise shown before the user's own source is processed must be identifiable as a sample. Opening a screen is evidence for routing only. |

## Flutter baseline before this implementation

The app already has seven catalog IDs, shared tool routing, category shelves and localized name, purpose and category matching. Keep these. The current filtered directory still offers See all, which opens the entire category. Its zero-match state supplies a message; the scope requires a clearly available way back to all tools. Verify in-session query and shelf position on both re-entry paths. The current Home variant has a local default; live remote switching is a separate contract.

The reference's longer catalog expands coverage, but its additional tools need a real source and destination. Defer Business tools, extra subject grids, a fourth Home tile, personalized shortcuts, fuzzy or AI search, remote catalogs and directory-level credit rules. Revisit additions when a supported tool or a demonstrated missed search changes the decision. The priority assumption is that names, short purposes and three groups are sufficient for this small catalog. Save examples of real missed queries before introducing synonyms or ranking.

## Acceptance for the implementation pass

1. Start offline. Exercise both Home variants, Type, Camera, Gallery cancellation and all three shortcuts. Open the same three tools from Tools and confirm identical destinations or starting formats. Back returns to the entry point.
2. From a fresh Tools tab, open every one of the seven IDs and each group's See all. Only tools in that group appear. Directory use never reduces credits. Record openings separately from downstream solve or generation outcomes.
3. Search `  FlAsH  ` → Flashcards; `condense` → Summary; `convert units` → Converter. Search a displayed Arabic purpose in Arabic; its target opens. Check a category query and no duplicate results. For `zzqx`, Clear restores all seven across their shelves.
4. From a filtered result, open a tool and return; switch tabs and come back. Verify query, matching results and scroll position. Clear and reopen the app to verify the default shelf view. Check larger text, RTL, keyboard access and a named clear action.
5. For this internal build, record passed routes out of the seven catalog entries plus three shortcut comparisons, and the expected match for each search fixture. These checks establish routing and search correctness. Evidence of learners finding tools unaided requires separate observation.

## Implementation and verification · 2 December 2026

The installed catalog filters by localized name, purpose and category. The clear action is available whenever the field contains text, and the browse-only See all action disappears while filtering. Browse shelves retain their own positions separately from filtered shelves. The new-question subject picker keeps the saved preference behavior without an extra Favorites line. The quiz entry identifies its sample exercise; Writing Helper labels the starter text as a sample draft until it is edited.

The default release ran on Samsung SM-G998B. The Home shortcuts opened their respective starting screens. A Flutter regression independently exercised a nonzero vertical offset on a compact phone; it checked both the scroll offset and the Converter label's screen coordinates after returning. In an offline Arabic emulator pass, the alternate worksheet card opened the camera viewfinder and canceling the system gallery picker returned to Home. The Arabic directory rendered all seven entries, and a large-text RTL widget check opened Converter by its Arabic purpose.

| Samsung release check | Result |
|---|---|
| Home → Flashcards / Quiz Me / Calculator | 3 of 3 opened. Tools reached the same format or entry screen. Ask Tutor and Type a question also opened. |
| Browse and categories | All seven destinations opened. Practice See all showed three entries, Study and write two, Calculate two. |
| Search and Back | Mixed-case Flashcards with surrounding spaces matched. The purpose queries condense, convert units, refine, evaluate and check your recall opened the corresponding screens. Back restored each query and its result-card bounds. |
| Recovery | zzqx showed No matching tools. Clear search restored all three shelves and seven entries. |
| Scroll and Back | A horizontal swipe moved the Quiz Me card's left edge from 511 to 121 physical pixels. The Mock Test card stayed at [590,689]–[1038,996] after Back and again after switching Home → Tools. All three shelves fit vertically at this handset's settings. The compact Flutter test covered a nonzero vertical offset. |
| Session boundary | Searching Calculate matched Calculator and Converter. The query survived a tab switch. After a process restart, Tools opened in browse mode with an empty query. |
