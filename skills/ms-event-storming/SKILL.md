---
name: ms-event-storming
description: "Runs a guided (text-based) Event Storming session to discover domain events, commands, aggregates and bounded contexts of a feature or product. Use when the user is starting a niche module, does not know how to split the domain, or asks to 'map the business flow'."
---

# Guided Event Storming

Base: ch. 2, "Event Storming" (p. 86-88).

## How to run it (in text, with the user)
1. **Domain events**: ask the user (or extract from the description) the relevant facts in the past tense: `SubscriptionCreated`, `PaymentDeclined`. List them in time order. Do not discuss technology.
2. **Commands**: for each event, what caused it (`CreateSubscription`) and who triggers it (user, system, schedule, another event).
3. **Aggregates**: group commands/events by the entity that guarantees the rules (`Subscription`).
4. **Policies**: "when X happens, do Y" (`When PaymentDeclined -> NotifyCustomer`). They become listeners.
5. **Bounded contexts**: circle groups of aggregates that share language and owners.
6. **Hot spots**: mark doubts, unknown rules, term conflicts.

## Output format
```
## Timeline
1. [Command] CreateSubscription (user) -> [Aggregate] Subscription -> [Event] SubscriptionCreated
2. [Policy] When SubscriptionCreated -> GenerateFirstCharge (module Billing)
...
## Proposed contexts
- Subscriptions: Subscription, Plan
- Billing: Charge, Invoice
## Open points
- ...
```
Then convert: contexts -> modules (`ms-modular-monolith-spring`), policies -> `@ApplicationModuleListener`, events that cross contexts -> public, versioned events (`ms-domain-events`).

Do not invent business rules: anything the user did not state becomes an open point.
