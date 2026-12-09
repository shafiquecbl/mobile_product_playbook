# Parcel drawer engineering handoff

**Decision.** Start the v2 drawer change locally against the supplied receipts. Hold the provider's immediate, global emission of `processing` and hold v2 release on the existing-cache path. An installed v1 reader fails on the proposed state, and v2 fails to reopen a previously readable disk receipt. Existing v2 also presents pending and confirmed empty identically.

## Outcome and path

A warehouse worker opens the parcel drawer online or offline. Show the last available status for that parcel, with a distinct pending view, a confirmed empty view, and the collected result when ready. Opening and checking are read operations. They must never initiate another parcel operation. Devices and OS versions, shipped builds, transport, storage format and provider implementation are unknown. The inspected Python slice represents installed v1 and candidate v2, not an installable app.

In `reader.py` the fixture runner reads `receipts.json` and passes each receipt into `open_drawer(receipt, decoder)`. The entry calls `drawer_v1` or `drawer_v2` and converts a KeyError or TypeError into a visible drawer failure. No cache writer or provider client is present. The proposed mobile adapter should validate cache reads and service reads at the same seam before rendering. The provider confirms parcel state; the cache writer persists a validated last observation associated with the correct parcel, and the drawer reads it. The displayed label is optional detail. A missing label is compatible with a confirmed collection.

## Client proof

From this directory run `python3 reader.py receipts.json`. Source SHA-256 prefixes are `11b7d33b3cca` for the caller and `d8a0a8322efa` for the examples. Below, quoted trailing spaces describe the printed values. Run succeeded; each cell records the visible result.

| Receipt / expected result | Observed v1 | Observed v2 |
|---|---|---|
| existing, ready with Bay 4 → Collected: Bay 4 | Collected: Bay 4 | Collected: Bay 4 |
| legacy-empty, empty → No result | `No result: ` | Check again |
| proposal, processing + null label → Processing on capable reader, legacy consumer insulated | Cannot open drawer ('processing') | Check again |
| old-disk, ready without label → Collected | `Collected: ` | Cannot open drawer ('label') |
| nullable-label, ready with null label → Collected | Cannot open drawer (can only concatenate str (not "NoneType") to str) | Same TypeError shown in drawer |

The old-disk and proposal rows also exercise the decoder a downgraded reader would use on those bytes. A stopped rollout alone cannot fix a persisted processing or ready/null record.

## Contract and recovery to implement

Product and provider owners must agree the wire contract and explicit version/capability selection, including clients without any capability. The supplied examples establish inputs only. Require a known string state; allow an optional string label. In v2 absent/null means no label, and an unexpected label type must not break the drawer. For ready show “Collected” plus a nonempty usable label. For empty show “No result.” For processing show “Processing” and a read-only “Check status” when an authenticated online read is available. Unknown/malformed state or transport failure yields an unavailable status or an explicitly last-known observation; never infer collection or emptiness. Prove response identity, freshness, operation, authorization and examples with the provider before wiring a live read. No new OS permission is implied by the slice.

For legacy clients, preserve the current accepted vocabulary and omit missing labels or send a string. Continue legacy provider behavior for unnegotiated readers. Do not fabricate an empty or collected outcome for an active parcel. If a truthful v1 result cannot be supplied, leave the feature disabled on that route. Keep the legacy cache readable and separate candidate data by schema/version, with v2 able to read existing v1 data offline. Preserve the last valid entry during parse failures and partial updates. If new data was already written to a shared store, inventory and repair or isolate it before downgrade; demonstrate a supported v1 reopen offline. Never translate processing into a terminal state to perform the repair.

On restart, reopen the cached parcel and label if present. Mark cached/offline status as last known. Without cached evidence show unavailable offline. A later successful read replaces the observation only after validated durable commit for the same parcel. Returning focus stays on the drawer heading/status; announce state changes once. Closing returns focus to the originating parcel. Devices, process death, cache commits, screen reader and provider transitions remain unverified.

## Sequence and release controls

1. Mobile engineer implements and demonstrates the five rows through the drawer, distinct accessible pending and empty states, unknown/malformed fallback, and offline restart. Produce actual supported build IDs, screenshots or accessibility output and persisted cache fixtures.
2. Provider owner supplies a revisioned read contract, negotiated routing and rollback examples including supported legacy unqualified calls, ready with optional label, pending, empty and unavailable. Pair with QA to replay old and new app builds against current, candidate and rollback provider routes. Verify that a client rollback can read already-written cache bytes, including offline on the warehouse device. The service environment and actual builds are required for paired acceptance.
3. Release owner enables the provider capability behind a disabled-by-default switch, verifies the legacy route, then enables capable readers. Monitor drawer failure, unrecognized state and missing-label fallback by app version, contract version and cache/network source using aggregate counts. Exclude parcel labels, raw payloads and identifiers. On a legacy parse failure, unreadable disk row or false terminal result, stop new emissions and expansion, restore the legacy route, preserve records and apply the verified offline cache recovery. Current evidence supports only local implementation.
