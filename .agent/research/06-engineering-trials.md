# Phase 6 · Independent operator and receiver tests

27 November 2026. [Decision map and source integration](06-engineering-handoff.md) · [Exact input briefs](fixtures/06-engineering-briefs.md) · [Standalone skill](../../.agents/skills/mobile-engineering-handoff/SKILL.md)

## Test setup

Two operators received a matched brief without the skill before authoring. For the eight skill-equipped trials, each operator began with an empty conversation history and a temporary folder containing only the skill, one brief and any explicitly supplied fixture. They were instructed to use no network, project history, grading criteria or other skills. Local runtimes could execute the supplied inputs. This is instruction-based isolation on a shared host. A ninth fresh engineer received only a produced handoff, the reader and its receipts for a separate implementation test.

The acceptance checks focused on output the next engineer could verify: trace the actual caller if supplied; assign the deciding authority; separate an edited input from a pending intent; interpret timeouts, conflict and deletion in order; distinguish the visible state from a confirmed effect; decide whether old readers still work; and distinguish evidence from proposed tests. Scope the handoff to the known product, target and available owners.

| Raw brief | Observed from the fresh operator |
|---|---|
| Field · matched | Kept the submitted original immutable and the later caption as a new draft. Proposed a conditional write and conflict review, tied callbacks to account and generation inside the serialized commit, preserved allowed input on photo revocation, and held automatic replay behind confirmed provider guarantees. Chose synthetic photos until retention is decided. Identified UI/authority differences and old-client and rollback gates. The no-skill operator also made the central decisions correctly, including dual-device conflicts and incompatible legacy writers. The skill-equipped output supplied more explicit local transitions, operation contract and evidence owners. |
| Reader · matched | Ran the ordinary drawer entry on five receipts against both reader versions. Found the installed v1 failure on the new enum, v2 failure on the old missing label, both failing on a null label, and v2 conflating empty and pending. Held the rollout. The unaided operator independently ran the same matrix and identified the same regressions. The test establishes reproducible correctness for this case. The [skill-equipped operator's actual handoff](fixtures/06-label-reader/operator-handoff.md) was then tested with a separate receiving engineer. |
| Dispatch | Separated acceptance of dispatch B17 from confirmation at the physical printer. A worker command followed by a crash proves neither zero nor one printed label. At minute 24 switched to lookup without resubmission; at hour four selected assisted reconciliation. Suppressed automatic worker/timer repeats, kept duplicate/out-of-order pushes from replacing newer state, and identified the missing downstream guarantee. |
| Deletion | Kept South/rev 9 as confirmed and North/base 8 as a contested draft. Marked a requested delete pending, required fresh session authorization after A → B → A, then rejected the late rev 9 snapshot and stale job after confirmed deletion at rev 10. Distinguished erasure from UI hiding. The fate of disputed draft content remains a product/privacy decision. |
| Export | Kept the private source score authoritative with no invented login, server or sync. Treated missing destination and partial write as an unresolved export. Proposed scoped reselection, inspection of the original artifact, capability-specific repair, a safe return to editing, and a native count/integrity check. A legacy source ID carries neither a completed export nor a valid destination grant. |
| Math | The operator exercised the supplied HTML in offline Chrome, including typed linear and quadratic examples, correction of the misread sign, camera denial, gallery cancel, outage/retry, late completion and reload. Distinguished a valid linear input missing from the fixture from an unsupported family. Visible free results establish the fixture behavior. The native lifecycle, service correctness and zero-debit ledger still need independent evidence. [Case replay and integration gates](../cases/first-app/engineering-handoff.md) |
| Issued pass | Replayed n8 within the provider's guarantee, kept 202 pending and accepted only P4 from authoritative confirmation. Preserved it after a late pending push. Distinguished cancellation of waiting from issuer cancellation. Mapped known states to PassStatus, rejected sensitive diagnostic fields and defined a physical-device timing check for the unmeasured subsecond claim. |
| Reservation replay · final isolated copy | Kept the minute-ten 202 distinct from completion, kept three seats as a separate draft and expected a 409 if submitted under the one-seat intent. Read r4 on day two without another POST. On day eight distinguished an already-saved confirmed result from a device that never observed it, and assigned an independent ledger check for the actual effect count. |

**Clarification and replay.** The API example initially said “Both fields are required” beneath the response block. The final wording names the two request fields and the separate pending response state. The fresh reservation operator correctly applied these shapes and their consequences for edited input and expired lookup. A design handoff cross-check also added explicit component/asset mapping and a measurable device constraint; the Issued pass trial exercised both the mapped component and the unmeasured latency claim. The final reservation package matched the distributed files byte for byte.

## Handoff-only implementation trial

The receiver had the [original target](fixtures/06-label-reader/reader.py), [receipts](fixtures/06-label-reader/receipts.json) and the previous [operator's handoff](fixtures/06-label-reader/operator-handoff.md). They had no skill, research, implementation answer or provider. They changed only the candidate reader in a scratch copy. The [receiver's exact change](fixtures/06-label-reader/receiver.patch) can be applied to a scratch copy for replay.

| Supplied or probe state | Actual candidate output |
|---|---|
| ready with Bay 4 | Collected: Bay 4 |
| empty, absent label | No result |
| processing, null label | Processing |
| old disk ready, absent label | Collected |
| ready, null label | Collected |
| new state awaiting_scan with a label | Status unavailable |

From the fixture directory, run `python3 -B reader.py receipts.json` for the original matrix. In a scratch directory copy the three inputs, run `patch -o candidate.py reader.py < receiver.patch`, then `python3 -B candidate.py receipts.json`. Probe the unknown state through `open_drawer({"state":"awaiting_scan","label":"Bay 4"}, drawer_v2)`. The new reader passed the local cases. No live provider routing, native accessibility, old-binary cache migration or actual warehouse operation was exercised.

## Scope and reopen conditions

Local executable evidence covers a fixture reader, a receiving engineer's candidate and browser behavior. Other scenarios are desk replays of supplied records. These observations establish feasibility on the named surfaces and do not estimate how much better all AI operators perform. A new capability, incompatible schema, unsupported OS behavior, consumer unable to use a handoff, or new provider/retention guarantee warrants reopening the relevant procedure. Real mobile release validation belongs in Phase 7.
