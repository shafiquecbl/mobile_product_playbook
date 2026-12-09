---
name: mobile-monetization
description: Use when deciding what stays free in a mobile product, whether ads, a one-time purchase, credits or a subscription fit a specific journey, and how to test that exchange without losing the user's outcome.
---

# Mobile monetization

Deliver a decision for one audience, journey and release. A decision can keep the current offer, propose a test or defer monetization. Label observed behavior, reported experience, assumptions and unavailable evidence separately. A screenshot establishes what was displayed in that state. It cannot establish eligibility, settlement, user preference or a successful purchase.

1. **Walk the free journey.** Write the user's task as a verb and a result they can inspect. Trace entry → work → result → use or save → return, including refusal and recovery. For a paid-only product identify what a prospective buyer can evaluate before paying and what existing buyers retain. Mark where effort is committed, what persists and the first moment a voluntary exchange makes sense. If an outcome is blocked, establish a working baseline before exposing anyone to a new paywall or ad.
2. **Choose the exchange.** Use [Value and measurement](references/value-and-measurement.md) to compare keeping the current offer with plausible alternatives. Name who benefits, when and how often. Price, free quota and trial duration each need evidence. If a specific value is missing, define how to learn it.
3. **Place each offer on the journey.** For ad-supported, rewarded or ad-free variants, use [Ad placement](references/ad-placement.md). For store offers, entitlements, trials, restoration or region-dependent billing, use [Subscriptions](references/subscriptions.md). Use both for a hybrid. Resolve overlap first, including ad-free purchases still being restored or a foreground event caused by billing. Going back, declining or losing connectivity should have a specified destination and preserved work.
4. **Design one decision-making test.** Use the measurement procedure below the model comparison. Define assignment, one variable, contribution, task and trust guardrails, exposure and reconciliation events, a stopping rule, and what evidence would change the decision. When a log or specimen is supplied, inspect it and return the actual discrepancies. A QA scenario without a build is a proposed check.
5. **Return the handoff.** State the choice and reason, strongest alternative, free journey and exclusions, price or offer evidence, applicable storefront and audience, failure behavior, experiment and rollback. For each critical unknown identify who can verify it, with which artifact and what result permits the next step. Make rollout conditional on resolving the affected unknowns.

## Completion check

Could a second operator answer these from the handoff?

- What can the person actually accomplish before paying, when declining, after a failure and on their next visit?
- At which precise transition might money or attention change hands? What rules suppress it? What does the person receive, when is it delivered and how is it restored or reconciled?
- Which counterfactual, denominator, costs and harms would change the decision? Which results were observed and which still need a device, store sandbox, consenting audience or settled report?

The bundled references support an offline design review. Recheck deployment-specific store, network, regional and audience requirements against current primary sources before shipping.
