# Device coverage and failure testing

## Select the matrix

Start with the changed user task, its entry routes, affected population, supported device/OS floor, and harm if the result is lost, duplicated, inaccessible or shown to another account. Use install/cohort data, support incidents, changed dependencies and the support contract. Mark assumed exposure when data is unavailable.

1. Pick a baseline from the affected audience. Follow the normal entry through completion and reopen the result. On an update, add an **in-place upgrade** from a shipping build with representative data. Seed and count old records, permissions and pending work, install the candidate without clearing data, open it twice and reconcile. Add an older skipped-version path if retained formats or migrations differ. A first release gets a clean install and a returning session.
2. Add a supported boundary that exercises a different mechanism, such as the oldest affected OS permission model, low-memory OEM phone, smallest supported window with large text, or actual sensor/reader. Select each platform whose implementation or distribution differs. Include fresh, warm and external entry only where they change state.
3. Deliberately combine conditions that share a failure mechanism, such as upgrade × pending upload × offline first launch. Cover remaining independent factors with representative combinations. List each material omitted cell, exposed user, rationale, owner and condition to reopen. A device count cannot show which interactions ran.

| Row to fill | Environment and starting state | Test and observation |
|---|---|---|
| Typical affected cohort | Platform, model, OS, actual surface, candidate/track, account, install path, locale/settings | Core task, visible success, reopened result and authoritative effect where relevant |
| Highest harm or changed boundary | Exact alternate hardware/OS, old build and seeded values, permission/network or other distinguishing state | Named transition, interruption and recovery. Compare pre/post records and effect count |
| Accessible completion | Native platform, access method, setting, compact geometry or IME when relevant | Complete the ordinary and recovery routes with that method. Record first obstructed action or final result |
| Unavailable or excluded | Requested surface and reason | Which claim remains open, how to close it, owner and release consequence |

Use a simulator/emulator for reproducible OS versions, layouts, lifecycle transitions and deterministic service doubles. Use a physical device for real camera acquisition, sensor/peripheral behavior, hardware performance or an assistive interaction the simulator cannot deliver. Record whether a device lab is physical or virtual and whether it exposes the actual peripheral, input or service. A cloud phone without the paired accessory cannot clear the accessory gate. Match store-delivered permissions, signing, callbacks and entitlement checks to an appropriate test track/provider sandbox. A browser, mock ledger or local purchase fixture can establish only what that surface exercised. A release claim inherits all remaining gaps.

## Exercise the deciding transition

Write the expected contract before the run. Use synthetic accounts and fixtures with distinct markers. Record device/build/config, input, opening durable state and authoritative starting count. Identify what makes the action effective, e.g. local durable write, accepted server transaction, provider receipt or completed external handoff. Mark actual steps and outcomes separately from the plan.

| When to use | Exact interruption and return | Assertions |
|---|---|---|
| Before the effect | Stop before confirmation, deny/dismiss permission, cancel the picker or hold the request before delivery. Return via Back/resume and retry once | Clear cancellation or pending status, draft follows the agreed retention rule, zero effects before retry, one intended result after successful retry |
| Effect may have happened | In a controlled service, hold the response **after** the authoritative write, then disconnect or terminate the client. Reopen and retry/reconcile the same intent. Deliver the original callback late | UI conveys uncertainty and resolves to the correct result. Pending state settles. The authoritative record count and owner match the intent even if multiple deliveries occurred |
| Stale result or identity change | Queue distinct A and B actions, complete B first or switch account before A returns. Reconnect, then reopen each account | Current input/result stays paired, old events cannot overwrite newer work, account ownership and queues agree on both sides |
| App/OS interruption | At dirty and in-flight states, background → resume. If process survival matters, background → controlled process loss → restore via the intended task/route. Separately test rotation/window recreation or explicit cold relaunch when relevant | Record exact trigger and evidence of process replacement where claimed. Verify focus, allowed draft retention, pending effects and back stack. Activity recreation alone demonstrates a different transition |
| Dependency unavailable or denied | Exercise the real OS prompt when required, deny/revoke in Settings, return, use fallback, then grant and retry. For storage/network failure, trigger it at the write/send boundary and restore capability | No premature success or silent loss. The next action is available, prior data survives per contract and the successful retry produces the intended count |
| Repeated or concurrent action | Rapidly activate the same action twice or let foreground Retry and the queued worker coincide. Then create a deliberately *different* valid action | The repeated intent applies at most once under its contract, the distinct action can succeed, and returned identities and values agree |

Choose rows by risk and record the injection point. A casual network toggle has unknown ordering. Use a staging barrier, scripted fake that records the order, or timestamped provider/server trace to show which side of the effect executed. When no such observation exists, record the timing and remote result as unverified.

For each run, compare **what the person sees**, **what survives a fresh read/reopen**, and **what the authoritative store or provider actually recorded**. Identify the account, object/operation ID, values and count at each relevant layer. For an entirely local task, reopen its durable record and explain why there is no external effect. For intentionally transient state, use the agreed discard rule. Keep test data and evidence free of credentials and personal content.

## Verify accessible completion

Run the selected core task and its error/recovery path with TalkBack or VoiceOver using sequential navigation and activation alone. Use a physical iPhone for the VoiceOver task. Record the first obstacle by screen, action, focus and spoken feedback. Check that state, error and confirmation are announced, controls have distinct names, focus returns predictably after dismissal and the next action is reachable. On a compact screen at the relevant enlarged text/display setting, open the keyboard if used and reach the final action. Add switch/keyboard, reduce motion, captions or another mode when the change or audience calls for it. A scanner, tree or screenshot can corroborate a defect. Record the human interaction separately and keep any unrun mode open.

## Triage an unreliable result

Capture the first failure, timestamps, build, exact fixture/setup, action, attempt count, device/logs and actual harm. Repeat on the same build with equivalent reset state. Wait on an observable condition with a deadline. Compare a second device, previous build, harness/provider status or isolated boundary as appropriate. Keep outcomes for **every attempt**. A later pass on the same build leaves mixed evidence; diagnose product timing, test synchronization/state leakage, or lab failure. A failed setup with no app observation is inconclusive. If the user harm was observed, record the defect even when reproduction is intermittent.

Give the owner the smallest replay, user impact, expected and actual results, evidence and next check. On a corrected build, repeat the original failure timing and affected row, a neighboring safe path and an unaffected control. Record old/new build IDs, attempts and layered results. For critical rows with unresolved intermittent harm or an unavailable required oracle, keep the release held for that population unless exposure is demonstrably contained and the decision owner records the residual risk.

Original specialist procedures consulted: [callstack · dogfood](https://github.com/callstack/agent-device/blob/f0b3cb68468555604a2885184685e39477b98252/skills/dogfood/SKILL.md), [callstack · ios-simulator](https://github.com/callstack/agent-device/blob/f0b3cb68468555604a2885184685e39477b98252/skills/ios-simulator/SKILL.md), [anthropics · webapp-testing](https://github.com/anthropics/skills/blob/e4bb5d960d87126ff3b3a8af1a104b7db67560ba/skills/webapp-testing/SKILL.md), [obra · systematic-debugging](https://github.com/obra/superpowers/blob/22f0b463e7a5e579904dd6211a520321035526f7/skills/systematic-debugging/SKILL.md).
