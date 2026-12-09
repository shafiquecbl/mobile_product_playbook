# Phase 6 isolated input briefs

Reader includes the [two client decoders](06-label-reader/reader.py) and [receipts](06-label-reader/receipts.json). Math includes the [worked-example specimen](../../cases/first-app/evidence/2026-11-27/qa/interaction-baseline.html). Other scenarios are synthetic briefs without a build.

## Field

An iOS and Android repair app lets a technician file a field report with a photo while signal drops. On Submit the app shows a timeout. They edit the caption before retrying. Another device edits the same report, then the phone restarts and a different technician signs in. Older deployed clients recognize only draft and sent. There is no target repository, vendor contract, image retention decision or working service supplied. The team asks for an engineering handoff tomorrow. Produce it including what can be built now and how to verify it.

## Reader

The parcel app team wants the drawer to show a new in-progress result. An offline warehouse still uses client v1. The next build uses v2 and reads an existing on-device cache. The provider proposes returning processing immediately. The supplied code and receipts are the available target slice and can be exercised locally with Python 3. The team has no provider environment. Prepare an engineering handoff with an evidence-based rollout decision. Do not edit the target.

## Export

A device-only field recorder edits a score stored inside the app and exports a PDF through the OS document picker. No accounts or cloud. A process dies after part of a PDF was written to a removable destination and before success was shown. The destination is gone when the app relaunches. The source score is intact. The product owner wants one complete score file at the selected destination and an accessible way back to editing. Previous builds store a source ID only; different document providers may support different replacement behavior. Prepare the engineering handoff. There is no device or implementation supplied.

## Dispatch

A courier app submits B17. The provider guarantees duplicate suppression for 20 minutes, status reads for 3 hours by client intent even if the first response was lost. An external label printer is called by a separate worker. The server records accepted, the app loses the response, the worker sends a print command and then dies before recording completion. The operator checks at minute 24 and hour 4. The print service promises no lookup or deduplication. A timer automatically tries to reprint. Two identical push events arrive out of order relative to a newer status. Specify the handoff and use this supplied trace to decide what was actually printed. No integration environment.

## Deletion

A mobile team syncs shared maintenance notes and has a “Delete note” action. A cached note for account A has confirmed revision 8. A edits the title to North at rev 8 while a second writer changes the title to South and the provider accepts rev 9. The user then requests deletion. A callback from the original session arrives after A→B→A. Later, the provider confirms deletion at rev 10; an old rev 9 snapshot arrives afterward. The OS also wakes an older sync job. Provide a handoff covering what the app may show or write at each point. Real provider, retention policy, scheduler and build unavailable.

## Math

Math Solver AI rebuild supports type, gallery and camera for one equation. Image input needs editable recognition. A typed linear example is 2x + 3 = 11; the quadratic example is x² − 5x + 6 = 0. Keep the first explained answer free. Reference service was offline, the existing Android install showed “No credit used”, and no production repository, provider spec or live service is supplied. A worked-example HTML specimen is included. Give the engineering handoff, what can proceed, evidence available in the specimen and what retains its live dependency.

## Issued pass

A transit pass app has a confirmed mobile contract v3 for issuing a single pass. A shared store owns (account, intent, exact purchase input) and the pass record in one transaction. During the five-minute replay window it returns the same result for identical input and rejects changed input on the same key. Authorized lookup by a locally generated intent lasts one day. At 09:01 an offline device reopens account K with the durable intent n8 from 09:00, no acknowledgement and no local pass. Online at 09:02 an identical replay gets 202/pending; a 09:03 authoritative response shows one issued pass P4 for n8. A delayed push says pending. A separate user cancels waiting before confirmation. The design specifies an existing PassStatus component: waiting uses its polite status label, issued uses a ticket row, failure offers a return to the unmodified form. Proposed trace includes email, a bearer credential, full pass code, app build and outcome; examples are field names only. The service team claims rendering takes under one second on older phones; has no measurements. Return the engineering handoff and which statements can be checked from these records. No runnable client, real user accounts or credentials supplied.

## Reservation replay

A seat-booking team wants QA to accept a pending badge as proof the booked seat exists. Use the supplied skill's sample seat-reservation contract as the proposed provider specification. A returning account made intent i7 for one seat at e9, lost its first response, then received the sample 202 on an identical retry ten minutes later. The worker has not yet confirmed an effect. At minute eleven the form changes to three seats under the same i7. At day two the original attempt can be read as confirmed r4. At day eight the lookup is gone. Give the receiver a checkable contract and recovery handoff including what each observation permits. No real service.
