# State ownership and interruption recovery

Use the sections that change the scoped outcome. Write the decisions against actual facts and operations in the handoff. A person reviewing it should be able to tell what survives an interruption, who can confirm completion and what the user can safely do next.

## 1. Identify the fact and its lifetime

For each user draft, committed record, permission, operation or other consequential fact, fill one row.

| Fact and scope | Who confirms it and who may write | What the screen reads, with freshness | Durable key and retention | Restore, clear or reconcile when |
|---|---|---|---|---|
| e.g. shared inspection, revision 8 | Service accepts writes conditional on the revision | Account database, last confirmed revision plus a separately marked draft | Account + inspection ID, draft retains its base revision | Reopen reloads both. Account switch closes the prior store. A rejected edit opens review. |

State whether the task is device-only, requires a live dependency, or supports disconnected work with later synchronization. A device-only outcome can commit fully to its local file or database. Leave out network retries, accounts or synchronization if the task has none. If an external system decides shared status, identify the authority even when every screen reads from the local store. Record how a new installation, an unhydrated store, a confirmed empty result and permitted stale content appear when those distinctions affect the flow.

Separate a temporary selection or navigation key from the user's work. Specify the exact durable checkpoint before showing “Saved” or leaving the screen. A relaunch can restore a small ID and reopen the draft from storage. Test screen recreation, process loss and explicit discard separately when their promises differ. If storage, backup or deletion of sensitive work matters, name which copy can persist and who may open it.

## 2. Resolve competing changes

If two writers can touch the same record, capture the edit's base version and identify how the deciding store detects a mismatch at commit. Pick the resolution per field or record. A replaceable preference may take the agreed winner. Independent fields may merge under explicit rules. When edits overlap and either matters, retain the permitted draft, fetch the accepted revision and offer review, reapply or discard. Record deletion versus edit behavior. A deleted record requires an explicit, authorized recreate path if recreation is allowed.

Test two edits from the same base, deliver responses in reverse order, then replay an older update after deletion. State the exact surviving values, saved draft, revision and user action. Handle old reads as well as writes so a late refresh cannot revert the screen or a newer committed row. If a single device has multiple editors, the same check can apply locally.

## 3. Bind asynchronous work to its owner

If identities or access can change, bind drafts, cached rows, queues, materialized files and callbacks to their owner. At sign-out or switch, invalidate the old session, detach observers and workers, and partition or purge retained data according to the product's promise. Decide the fate of unsent work. Check the owner, live session generation and record or operation identity at the point of committing a callback. Recheck inside the serialized write or transaction so a concurrent switch cannot admit an old result. Reconcile any allowed old-account result only inside that account after fresh authorization.

For deletion, distinguish a requested deletion from confirmed erasure. Specify which local and remote copies and pending writes are in scope, when access ends, what confirms completion, and how old work is rejected after deletion. Keep only the minimal permitted evidence needed for reconciliation. Test an old callback after A → B, after signing back into A under a new session, and after deletion. Inspect stored rows, queued work, visible content and notifications for leakage or resurrection.

## 4. Recover an operation whose outcome is unknown

When work can outlive the screen, describe the operation in order.

1. Before starting, persist the scoped intent and stable identifier if restart must recover it. Bind it to the same meaning and immutable input or version. Specify who owns the side effect and which signal confirms completion. If local enqueue and intent storage can split, specify how restart discovers and repairs either partial state.
2. On relaunch, look up the original operation or inspect a verifiable committed artifact. For OS-managed work, reconnect to the existing job or session and check its status. Identify scheduler constraints, expiry, cancellation and user force-quit behavior for the target platform. A transfer finishing can still leave remote processing pending.
3. Map each possible observation to the screen and next action. An accepted job shows pending. Confirmed completion opens the recorded result. A known rejection preserves eligible input and offers correction. An indeterminate outcome retains the operation, shows “Check status” or a defined recovery/contact route, and prevents an independent repeat. Name a deadline and fallback for missing status. Permit same-intent replay only within an evidenced deduplication contract, including key scope, input match and retention. A local cancel request may leave a remote effect to reconcile.
4. Replay repeated taps and a lost acknowledgement after the effect committed. Restart before and after local result persistence. Check the number of committed effects, exact restored screen, and whether a later stale callback can overwrite a terminal result. Record any missing provider guarantee and the owner and evidence required before enabling repeat.

## 5. Recover a selected file or permission

When the input or destination belongs to a file provider, record whether the app imports a private copy or opens the original in place. State the scope and lifetime of the grant and which intermediate data may persist. On return, check the grant and actual read/write access again. Handle picker cancellation, moved or deleted content, revoked permission and an interrupted write. Preserve the authorized draft, provide a scoped picker or alternate destination, and validate the selection before associating it with the old intent.

For export, name the point when the output is complete. Use staged output and atomic publication when the destination supports it. Otherwise describe cleanup or inspection of a partial file before repeat. Replay revocation between selection and use, plus process loss after bytes were written but before success was shown. Check draft survival, the visible destination and the count and integrity of finished files. Treat external providers’ replace, access and cleanup guarantees as integration questions when undocumented.

Optional source notes: [Android offline-first architecture](https://developer.android.com/topic/architecture/data-layer/offline-first), [Expo data fetching](https://github.com/expo/skills/blob/8f2b6c0c65533e695243aa401eaa1cb6f1fe86c2/plugins/expo/skills/expo-data-fetching/SKILL.md) and [PowerSync state and sync](https://github.com/powersync-ja/agent-skills/blob/dbea3871618aa8fbccd75625561bb7ee7de08f5b/skills/powersync/SKILL.md).
