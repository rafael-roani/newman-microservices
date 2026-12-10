---
name: ms-ddd-bounded-contexts
description: "Models the domain with 'just enough' DDD (ubiquitous language, aggregates, bounded contexts) and maps contexts to Spring modules/services. Use whenever the user defines modules, main entities, domain class names, aggregates, or asks 'where does this rule live?' or 'how do I split the domain?'."
---

# Just-enough DDD for module boundaries

Base: ch. 2, "Just Enough Domain-Driven Design" (p. 77-89) and "The Case for DDD for Microservices" (p. 89).

## Ubiquitous language
Use the business terms in the code (in the business's own language, if it is not English): `Subscription`, `Invoice`, `Charge`, not `Record`, `Item2`. Same word, same meaning within a context. If the same word means different things in different areas, that is a sign of two bounded contexts.

## Aggregate
- Unit of consistency with its own lifecycle and one root (`Order` with `OrderItem`).
- Belongs to **one** module/service. Outside it, it is referenced by ID only.
- A transaction changes one aggregate at a time; consistency between aggregates is eventual (events).
- In JPA: the root is an `@Entity` with a repository; children have no repository of their own; references to other aggregates are `UUID customerId`, never `@ManyToOne Customer`.
- Model transitions as methods (`order.confirm()`), with an internal state machine.

## Bounded context
- Boundary within which a model is valid. Hides internal models and exposes a minimal shared model.
- The same concept may exist in two contexts with different data (Customer in Billing vs Customer in Support). Do not force a global "Customer".

## Mapping for this project
- Start with 1 bounded context = 1 Spring Modulith module.
- Large contexts may become several modules/services later, but aggregates are never split across services.
- Generic modules (identity, security, notifications) are supporting contexts; niche modules are the central contexts (core domain).

## Output when modeling
1. Glossary (term, meaning, context).
2. List of contexts with responsibilities.
3. Aggregates per context (root, invariants, states).
4. Relations between contexts (who consumes what; synchronous or event).
To discover this with the user, use the `ms-event-storming` skill.
