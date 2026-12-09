---
name: mobile-ux-behavior
description: Use when a mobile product has an agreed task and the team needs to choose an interaction across first use, return, completion and recovery, before visual design or implementation.
---

# Mobile UX and behavior

Start with the scope, supporting observations, the target device context and whatever the team can inspect. Produce a flow another designer can sketch and another reviewer can replay. Preserve the agreed input routes, outcome, constraints and acceptance examples.

Use the [execution checklist](references/checklist.md). At the uncertain decision, run the [cognitive walkthrough](references/cognitive-walkthrough/procedure.md) on matched alternatives. This bundled MIT procedure comes from [cocodedk/claude-audit-skills](https://github.com/cocodedk/claude-audit-skills/tree/f56ec28de2b8c65c54f1452f2da0d38f3ddf0ff5/skills/cognitive-walkthrough). Apply the four questions to concrete actions and feedback. Treat predictions as reviewer judgments and record unknowns when the evidence runs out.

For a before/after redesign, use the [matched task and exception check](references/checklist.md#compare-an-existing-screen-with-a-redesign). When grouping or placement affects the choice, trace which object each label or action belongs to and compare the work to the same outcome. For skipped actions, distinguish an unseen cue, difficulty acting and a deliberate choice. For mistakes or interrupted submissions, follow the recovery checks in the checklist.

For opening an item, loading its first useful content, or returning across a layout change, run the [navigation and arrival replay](references/gesture-and-motion.md#navigation-and-arrival). For a control whose label, size, source, result or destination changes, run the [in-place and destination checks](references/gesture-and-motion.md#changes-without-a-drag).

When either alternative uses dragging, swiping, a moving surface or a frequently repeated transition, run [Gesture and motion checks](references/gesture-and-motion.md) before selecting it. Show both variants in the same phone context. Match the strength of the claim to what the prototype can exercise.

Deliver the chosen interaction, the trade-off, dated walkthrough results and the condition that would change the choice. Keep case evidence with the case.

## Choose the destination and its return path

For recurring peers, sketch tabs. For many occasional destinations, test a searchable index or a navigation hub. For a short choice inside an ongoing edit, try a contextual sheet; give a distinct task its own destination. Trace a frequent and an infrequent route. Cancel and confirm a change, then verify draft, selection and focus on return. Mark which subsequent action is optional and show a recognizable end to a completed task.

Compare a new empty collection with a search yielding zero matches: create or import in the former, refine or reset in the latter. If a control looks interactive, exercise it or revise the signifier. Distinguish a temporary preview from a change that persists after leaving. For an event outside the app, trace its destination with notifications enabled, denied and stale. For sensor-dependent actions, try denial and failed recognition and provide a usable alternative.

For a frequent one-handed entry, compare the current steps with immediate capture followed by correction. Count typing, reaches and repair steps, including the case where a default is wrong. A suggested next step should stay reversible or have an explicit commitment when it matters.
