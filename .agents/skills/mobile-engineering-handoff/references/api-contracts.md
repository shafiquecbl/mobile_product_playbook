# Define the boundary that delivers the outcome

## Identify the caller and provider

Trace one user action from the real entry point to the component that can confirm its effect. Record the caller, provider, owner, contract revision or source location and supported app versions. Mark each behavior as observed, specified by the provider, proposed or unknown. An unavailable provider can be represented by a fixture. Name who must confirm which guarantee and what evidence would allow integration.

- **Local repository or OS/SDK boundary.** Give the actual or proposed method or callback, typed input, output, cancellation/unavailability, permissions or OS floor if applicable, and persistence through interruption. Example fixture: a file picker launched for draft D returns a denied, canceled or readable selection after the editor is recreated. Restore D, associate the result once and keep its existing attachment on cancellation. A local-only change needs no HTTP endpoints.
- **Remote request.** Give the operation and version, method/path or RPC, authorization scope, content type, minimum request/response fields, required/optional/null semantics, units, limits, server-managed fields, and representative success and error messages. Include ordering, freshness, pagination or write preconditions only where the outcome depends on them. Validate incoming shape at the boundary. If the provider owns an OpenAPI or comparable schema, cite its operation and revision and pair it with a fixture.
- **Push, event or SDK callback.** Identify the producer, trigger, receiving lifecycle, event identity and operation/account correlation. State what duplicate, missing or out-of-order deliveries mean, and what authoritative read restores current state on return. Replay an old callback after a newer result or account switch. The visible state must still belong to the current operation and account.

## Recover an uncertain write

Apply when a timeout, duplicate tap, process death or background redelivery could repeat an effect. A timeout can occur after commit.

1. Allocate and persist one intent ID before the first send, scoped to the account and operation. Bind it to the original normalized input. A deliberate new action gets a distinct identity. Protect persisted sensitive input and retain only what recovery needs.
2. Specify the provider guarantee for concurrent duplicates, completed replay, changed input with the same ID, and key retention measured against the longest permitted retry. Identify how the provider ties its record to the effect. If a separate worker/vendor commits it, require evidence of downstream deduplication or reconciliation at that boundary too.
3. Persist or derive an authorized status lookup available even if the first response never arrived. Distinguish accepted/pending, committed with result, confirmed failure and unknown. Define expiry of both the replay guarantee and the lookup. Only treat absence as proof of non-commit when the provider guarantees that interpretation. On cancellation distinguish stopping the wait from a confirmed remote cancellation.
4. Assign one retry owner, limits and deadline. Honor provider delay guidance. Resume in the same account. When the replay window ends, switch to lookup or assisted reconciliation. Preserve the pending record and provide a return/check-status action. With no safe replay or lookup, block automatic resubmission and name the provider decision needed. Check using concurrent requests, a lost response after commit, restart and a late retry. Observe the authoritative effect count and user-visible outcome.

## Worked wire fixture

Proposed contract for a seat reservation. Times and names below are fixture choices. The service accepts authenticated requests for the current account. Payloads use JSON. The client creates and saves opaque intent `i7` before sending.

```http
POST /v1/reservations
Idempotency-Key: i7
Content-Type: application/json

{"eventId":"e9","seats":1}
```

```http
HTTP/1.1 202 Accepted
Location: /v1/reservation-attempts/i7
Retry-After: 5
Content-Type: application/json

{"state":"pending"}
```

The request requires both eventId and seats. The 202 body carries only the pending state and never establishes a confirmed reservation. The fixture accepts a nonempty event ID and one to four seats. Within 24 hours of first acceptance, the provider claims (account, create-reservation, intent) atomically with durable reservation work. Concurrent identical input returns the same attempt. Changed input returns 409 and `application/problem+json` with `{"type":"https://example.invalid/problems/intent-conflict","status":409,"title":"Request changed"}`. An authenticated GET to the known attempt path can return 200 with `{"state":"confirmed","reservationId":"r4"}`. A worker must apply at most one reservation per attempt. Only confirmation enables the ticket. After 24 hours, read the retained attempt without posting again. In this fixture lookup lasts seven days, then the app directs the person to reservation history or support with the saved reference. Missing or inaccessible status leaves the effect unresolved.

Map each material problem type/status to a user action and safe diagnostic fields. For example, validation returns the person to the preserved input, expired authentication requires same-account reauthentication before lookup, and an unrecognized or malformed response about a write leaves it unresolved. Use stable codes for branching and localize the explanation. Record only approved operation/version, coarse outcome and elapsed time; omit credentials, raw bodies, sensitive user content and private identifiers from logs or problem detail. Inspect one redacted trace and the displayed recovery action.

## Prove compatibility across releases

1. List supported installed app versions, provider candidates, and rollback targets. Check the actual older parser/caller against changed examples, including absent/null fields, unknown fields or enum values, and changed requirements/defaults when relevant. An unknown business state must avoid granting a benefit or inviting a repeat write. If the installed decoder rejects it, preserve its accepted representation via version or capability negotiation. A future client fix cannot repair an installed binary.
2. Exercise the real consumer adapter against fixtures. Capture what it sends, what it reads, and the resulting UI/repository state. Replay the same interaction against the provider in a named starting state. For writes independently check the effect count or durable result. Record app and provider versions, fixture, expected/observed result and remaining gap. A passing mock proves the client side only. An unavailable build leaves its compatibility cell open.
3. Expand provider support first, verify old app × candidate provider, then enable the new app path. Check new app × current/rollback provider or give it a capability guard and fallback. Name the release owner, signal and stop condition (e.g. new parse failures in an older supported build), and how to disable the new representation while preserving outstanding work. Retire the old behavior only after the support policy and release evidence permit removal.

Optional source notes: [HTTP semantics](https://www.rfc-editor.org/rfc/rfc9110.html), [problem details](https://www.rfc-editor.org/rfc/rfc9457.html), [Addy Osmani on interface design](https://github.com/addyosmani/agent-skills/blob/e997ac5b9a74eab332d5e9793bb38a38c8cfdd74/skills/api-and-interface-design/SKILL.md), [OpenAPI skill](https://github.com/wshobson/agents/blob/c96b5f6552dba32e4492307493ee613581430715/plugins/documentation-generation/skills/openapi-spec-generation/SKILL.md) and [PactFlow verification](https://github.com/pactflow/pactflow-agent-skills/blob/37d3eea3d14b77c5b438d5f30c7b813b9a173f70/plugins/swagger-contract-testing/skills/pactflow/SKILL.md).
