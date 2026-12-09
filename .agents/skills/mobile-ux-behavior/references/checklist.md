# Choose and review a mobile interaction

## Frame the decision

- Read the agreed scope and the evidence for the current flow. Identify the starting state, intended outcome, available input, first and repeat conditions, and who can run the check. Write a neutral task in the person's terms without giving away control names.
- Mark each material claim as observed on device, reported, inferred, proposed, or demonstrated by a named fixture. State where the reference run stopped. Keep a competitor's result attached to that competitor. Use text sketches if there is no running candidate.
- Name the decision the person faces at the uncertain point. For a psychology claim, write the visible cue → predicted action → observable signal. Name a competing explanation or context in which the choice would be worse. Tie the signal to the person's goal. Retention, taps and time each answer a different question.
- For a skipped or abandoned action, distinguish what someone saw, whether they could complete it, and whether they wanted the outcome then. Use available observations or quotes and mark unknowns. Change one thing that separates plausible explanations, such as keeping a cue visible while simplifying its input. Record where the next attempt diverges and what result would weaken the explanation. A considered choice to skip can be a successful outcome.

## Compare before choosing

1. Sketch two viable versions of the uncertain interaction. Use the same start, task, input and completion criterion. Name the difference. Compare each at the intended phone size in the same surrounding screen, resetting the fixture between runs. When only text is available, describe each screen at the intended viewport and flag layout, timing or touch claims for a working prototype. Paper can exercise choices. Use a stateful fixture for persistence, or a touch-capable prototype for gesture behavior when available.
2. Read and run the four-question action review in the [bundled cognitive walkthrough](cognitive-walkthrough/procedure.md). For each decisive action in both versions, examine the person's immediate goal, what cue they can notice, what effect its label suggests, and what feedback confirms progress. Anchor the judgment in visible text or a specified state. In a desk review, any learnability rating is a prediction. Record gaps instead of inventing a persona, mood or first tap.
3. Compare the same paths side by side, including a condition favorable to the alternate. Pick a provisional version, state what becomes easier and what could become harder. Specify the observable result that would reverse the decision. If both fit equally well, name the unresolved difference.
4. Revise the weak transition and replay it. For instance, a generic confirmation action after image selection may mean either submit or edit. Name the intended action, inspect its actual destination, then trace how to reverse a mistake. Report the before and after trace.

## Describe behavior and run the handoff

- At each consequential state record what the person sees, can do, and gets back. Trace first entry, return with work in progress, cancellation/Back, and relevant external routes. When a permission can be denied, request it at the action that needs it and trace an independent route or a clear way back. For a draft, distinguish a temporary switch away, system recreation and explicit discard. Record what can actually be restored in each. Flag untested storage or device behavior.
- For inferred or machine-generated input, make it possible to compare with the source, correct a meaningful mistake and see which value was submitted. Leave the correction screen, revisit the same source and submit again. Compare the result with the uncorrected value. Also check what happens when the source genuinely changes. For pending work, report real status. Claim a result or a percentage only when the system can support it.
- Walk a realistic success case and failure/recovery on the chosen version. Keep all release acceptance cases traceable. Record task, starting state, action chain, final state, method (paper, prototype or build) and unresolved check. Where accessibility affects the interaction, specify focus, labels, alternatives to gestures or announcements, and the device check needed.
- If the deciding question concerns a gesture or transition, run [Gesture and motion checks](gesture-and-motion.md). If someone must repair input or find out whether a request took effect, use [Recovery after submission](#recovery-after-submission).
- For a desk review, use the bundled walkthrough's four questions and attributable observations. Omit invented participant traits, completion percentages and improvement estimates. When participant sessions or recordings are available, give a goal without control names, note the first unaided action, any help and the actual final state. Separate observed behavior from participants' explanations. If the same people try both alternatives, vary which version comes first and record order. Prior exposure can teach the second route.
- Hand off the selected flow with concrete content, release boundaries, provisional assumptions and the next verification owner. Reopen when a matched task contradicts the selection, a missing dependency changes the states, or an agreed route fails.

## Navigation and return

For a tabbed or nested flow, follow the promise of each label, chevron and header action to its actual destination. A tab should support a recurring task. Try the last item behind floating navigation, switch tabs, return, and compare the scroll position, filter and draft. For a system-owned picker or permission sheet, exercise cancellation from the real entry point when available. Reopen the form with the keyboard visible and check the next action remains reachable.

## Recovery after submission

- **Invalid input.** Show what needs changing next to the affected value and make it reachable from the error. Keep the entered values, including the invalid one where safe to retain. Change only the erroneous value and submit again. Check the exact corrected payload and resulting state.
- **Known service failure.** Explain which work the person can recover. Show a retry when it is safe, or a viable alternate route. Retry from the retained state and check the result.
- **Outcome unknown.** After a consequential send, reserve or save, a lost acknowledgement can hide a successful commit. Bind the pending view to that attempt and show how to check its authoritative status or get help. Allow repeating the same request only if the service can prevent duplicate effects or confirms the first never took effect. Show confirmation only on matching evidence. Keep any later edits as a separate draft. Replay rapid repeated activation, leaving and returning, and a late receipt after an edit. Check that the original attempt resolves once, the receipt refers to the submitted value, and the latest draft survives. When the service contract is unknown, specify the dependency and mark the single-effect outcome unverified.

## Compare an existing screen with a redesign

When a redesign groups multiple rows, adds a preview or moves an action, trace one example through both designs before recommending the change.

1. Freeze the same role, task moment, records, values and permissions in both alternatives. A post-activity summary and an active session serve different jobs. If the candidate changes the job, write a separate brief and identify who still needs the original.
2. Give the primary task a concrete target. Also pick one important exception, such as a misfiled receipt in grouped mail or a sold-out departure between two available ones. For both designs record the first cue, information visible before opening, actions needed, outcome, and route back with selection and position preserved. Say which actions are inferred from a mock-up.
3. For every new summary or preview, name its source record and what happens when it is stale, missing, private or wrong. Trace the route from summary to source, correction and return. Count any extra reveal or scroll for the exception as well as avoided opens for the common task. If the preview requires new data, hand that dependency to engineering.
4. Decide which treatment to keep under the stated conditions. Name a counterexample that would reverse the decision, and an observable check using the same records on the candidate. A creator’s prediction that something is easier remains a hypothesis until exercised.
