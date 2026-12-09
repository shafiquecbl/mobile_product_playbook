# Recent activity, History and Saved · on-device v1

2 December 2026 · Internal Android release scope. A learner can leave after solving a question or sending a Tutor message, then recover the same work from Home or Profile after a restart. A bookmark keeps a solution easy to find. The complete path must work with the network off, including deletion.

**Owner decision, 2 December.** The active release covers solved questions and imported previous questions. Home Recent, History search, Saved, Delete, Undo and Clear all operate on these records. Tutor conversation history, interrupted replies and retry are deferred until the AI Tutor is functional. Tutor observations and contracts below are retained for that later review. Clear all in this release covers only solution history and its bookmarks.

## Reference observations

[Original APK device observations](evidence/2026-12-02-activity/observations.json). The installed reference was Math Solver AI 1.0.0 (1), copied from the Samsung to a fresh Android emulator. The operator created identifiable test records. The earlier [Samsung walkthrough](case.md) separately recorded a failed Tutor reply that reopened with Retry and a calculator with its own history.

| Probe | What appeared |
|---|---|
| Start clean | Profile → History showed “No questions yet” and Scan your first problem. Tutor → Recent chats was separately empty. |
| Send one Tutor message | Sending “Explain prime numbers 7319” produced a Recent chats entry and one Profile → History row labeled General · Tutor. The History screen now exposed search, All, Saved, General, Today and More. The Home feed inspected after sending still showed scanning, subjects and tool shortcuts. A combined Recent feed on our Home is an intentional product choice. |
| Reopen and retry | Leaving while Tutor was thinking, then reopening the row, restored the exact prompt with Stopped and Retry. Retrying entered the thinking state again and left one History row. The same thread remained after a force-stop and offline relaunch. |
| Calculate then compare | Calculator → 7 × 8 = 56 → Calculator History showed the expression and answer. Tapping the entry returned to the scientific keypad displaying 56. Profile History still contained only the Tutor thread. |
| Try to produce a bookmarkable answer | The typed test question “7319 plus 1” reached Reading your question, then a timeout with No credit used. After restart, Profile History contained no extra solve row. Saved showed an empty state instructing the learner to bookmark a solution. A right swipe on a Tutor History row also left Saved empty. Without a completed reference solution, the bookmark control, populated Saved view and unbookmark persistence remain unverified. |
| Delete one | Swiping left on the synthetic Tutor row removed it from History and Tutor Recent chats. The screen displayed “Deleted · Undo”. On a second synthetic thread, a tap at the banner text did not restore the item in this run. The label establishes an Undo invitation. A successful reference Undo is unverified. |
| Clear intent | History → More → Clear all opened a confirmation naming both questions and saved solutions. Cancel returned to the intact thread. Confirm on a separate test thread removed it. After a force-stop and offline relaunch, Profile History and Tutor Recent chats were empty. Calculator still had 7 × 8 = 56. This confirms the effect on real Tutor and Calculator records. The warning about saved solutions could not be tested with a completed reference answer. |

## Release decisions

| View or action | v1 contract |
|---|---|
| Fresh install | Home shows the solve entry points. Hide the Recent section until there is real activity. History and Saved each explain their empty state and offer an appropriate way back. Opening tools or browsing examples creates no learner record. |
| Home → Recent | Show the latest three eligible activities across completed solutions and submitted Tutor threads. Use the same IDs and destinations as History. Show the question or first message, type and actual subject if known. Offer View all when there is more. Reopening an item, bookmarking or editing a draft does not change activity order. |
| Profile → History | The toolbar clock and Profile History open All. Profile Saved opens Saved directly. Group records by local calendar day and order newest learner activity first, with a stable tie-break. Search case-insensitively within the selected view by question or thread title. Clear restores that view. Back from detail preserves filter, search and position. |
| Completed solution | Commit one record after a real answer is available. Keep original input, known subject, the answer and the delivered steps together. Reopen the stored result offline, including from Saved. Reopening is read-only and consumes no credits. An unsupported or failed solve keeps an editable input for recovery in its own flow. It contributes no completed solution or bookmark. |
| Tutor conversation | The first sent learner message creates one thread record immediately. Follow-ups update that thread's activity time. Persist genuine sent turns, actual replies if available, and stopped or failed state. Offline reopen displays the original transcript. Retry requires an explicit action. An interrupted pending reply reopens as interrupted, with the sent turn intact. An unsent-only draft belongs to Tutor. A new blank chat does not populate History. |
| Save and remove bookmark | A completed solution can be bookmarked from its answer screen. Saved is a filtered view of the same record. Toggling off removes only the bookmark. Returning from detail stays in Saved and shows its empty state after the last removal. Duplicate taps, reopens or retries must not create extra rows. Tutor bookmarks and study-material collections are deferred until those features define a saveable output. |
| Delete one or clear all | Expose a labeled per-item Delete action in History and distinguish it from Remove bookmark in Saved. Support left-swipe and a visible menu equivalent. A single delete identifies the item and offers an accessible Undo. Undo restores its ID, detail, bookmark and original list order. Reopening the app after a committed delete keeps it deleted. Clear all requires a separate confirmation saying it also removes bookmarks and Tutor history. Cancelling preserves everything. Confirming removes the owned record, bookmark, detail payload and any draft attached to that thread in one durable operation. Preserve unrelated preferences, calculator history and standalone unsent drafts. |
| Tool boundary | Calculator owns editable calculation history and its own clear action. Converter edits, opening a study tool and sample material do not populate global History. Revisit other tools once an implementation can persist and reopen the learner's actual output. |
| Device and recovery | Store stable record IDs independent of display text, subject translation and list position. A repeated deliberate solve can create new work. A double tap or retry of the same submission creates one record. Persist before reporting Save/Delete success. On storage failure keep the prior visible state, offer retry, and prevent a delayed reply from resurrecting deleted work. No account, sync, raw worksheet photo archive or backend dependency for this slice. |

The first slice prioritizes reliable local reopen and removal. Home previews three items because the full list is one tap away. Three is a product decision to validate on the handset. Retain the approved History/Saved presentation and local search. Defer extra subject filter chips until real history volume or observed search misses justify them. Defer bulk export, cross-device sync and bookmarking generated study material until their ownership and reopen paths exist.

## Existing Flutter build and migration

The current binding selects a demo activity service. When the recent key is absent, it supplies four example equations. The repository stores separate lists of equation strings. Reopening reconstructs an answer with the current solver. The Tutor row currently points to the example conversation and a shared draft. These paths are the migration baseline, not evidence that the learner created those items.

Use one local activity index with typed records and links to the owned solution or thread snapshot. Home, History and Saved should reflect the same committed action. For existing installs, import stored recent and saved values once, including saved-only entries. Merge duplicate links to the same legacy equation and preserve bookmarks. Do not import the demo fallback or a synthetic Tutor row. An explicitly stored equation resembling a sample may be genuine and must survive. Where an older record has only input, show it as a previous question with an explicit solve-again action. Never fabricate its original answer, steps or timestamp. Preserve existing Tutor drafts and Calculator's storage. Home's three-item preview is a display limit. Do not evict bookmarked records silently when applying any storage limit.

## Acceptance for the implementation pass

1. Fresh offline install → no synthetic rows. Complete a supported equation, leave, restart offline. Home Recent and History show it once. Change the active solver or disable it in a test fixture. Reopening still shows the original answer, steps and subject.
2. Submit two distinct solutions with the same visible equation and different contexts. Save one, reopen from Saved, unsave and return. Only that item's bookmark changes. Re-save, delete it, then use Undo and verify the original item and bookmark return. Delete it again, let Undo expire and verify all three views after a restart.
3. Send one Tutor prompt, interrupt the reply, restart, then reopen it from Home and History. The sent text and accurate status remain. Follow up or retry within that thread. An unsent-only draft stays out of all three lists.
4. Create four activities. Home shows the newest three. History has all four. Bookmarking and reopening the oldest does not move it. Search, change filters and reopen in English and Arabic, including a no-match recovery. Back restores the original list position.
5. Create one bookmarked solution, a distinct solution, a Tutor thread and a calculation. Cancel Clear all, then confirm. Reopen offline: global History, Saved and Home Recent are empty. Calculator still reopens the calculation. Verify failed writes and in-flight replies cannot partially delete or restore items.
6. Upgrade with a saved-only legacy equation, overlapping lists, a missing recent key and an existing Tutor draft. Restart twice. Preserve real input and bookmarks once, show an honest legacy state, and keep the draft.

Release evidence = observed create → reopen after a cold start → unsave or delete for each supported type. Learner adoption, AI response quality, general study generation and cloud retention belong to separate reviews.

## Solution slice verification · 2 December 2026

On the Samsung SM-G998B release, the operator entered `3x+5=371` under Math, obtained `x = 122`, bookmarked it, expanded the steps and found it in Home Recent. With Wi-Fi and mobile data disabled and Android reporting no active default network, the operator force-stopped and relaunched the app. Profile → Saved reopened the same question, subject, answer and steps. The expanded screen labels matched the original, including `3x = 366` and the final division step. Removing the bookmark returned to the empty Saved view. The question remained in History. Device connectivity was restored.

All 101 Flutter tests passed. A stored answer for an unsupported input verified that reopen reads the saved result independently of the current solver. Separate fixtures cover same-text solutions with distinct identities, queued bookmark writes and real legacy input, including saved-only entries. The next slice adds submitted Tutor threads. History search, day grouping and delete/Undo/Clear all remain pending.

## Solved-question release verification

2 December 2026 · Flutter release installed on Samsung SM-G998B. Android reported no active default network for the following checks.

| Path | Observed result |
|---|---|
| Home → See all | Four known QA solutions existed. Home showed exactly the three newest in order. See all opened four under Today. |
| Search → Saved → answer → Back | Searching for 851 matched only `2x+1=851`. Saved reopened `x = 425`. Back retained the query and matching item. |
| Delete from menu → Undo | The bookmarked row disappeared. Undo returned it to its original position and to Saved. |
| Swipe → Undo expiry → cold start | A different test row disappeared, the Undo action expired, and the row stayed deleted after relaunch. |
| Clear all → Cancel → confirm → cold start | Cancel preserved the three remaining QA rows. Confirmation removed them and the bookmark. Saved showed its empty state. After a second cold start Home had no Recent section and History was empty. |

The automated suite passed 105 tests, covering original snapshot recovery, legacy storage cleanup, preserving calculator data, preferences and drafts, failed writes, Undo retry, date grouping and filter/query/scroll restoration. The focused Profile suite also passed with Arabic Saved search and no-match recovery. The device was returned to Home and its original network settings were restored. The next on-device review is equation entry and correction.
