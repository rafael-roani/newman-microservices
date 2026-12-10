---
name: ms-information-hiding
description: "Applies information hiding when designing the public API of a module or service: what to expose, what to hide, DTOs vs entities, stable contracts. Use whenever the user creates endpoints, public module interfaces, DTOs, events, or asks 'should I expose this?'."
---

# Information hiding

Base: ch. 2, "Information Hiding" (p. 58-60) and ch. 5, "Hide Internal Implementation Detail" (p. 160).

## Idea
A good boundary hides as much as possible and exposes as little as possible. Everything hidden can change without coordinating with anyone; everything exposed becomes a contract. The smaller the contract, the cheaper it is to evolve and the easier it is to extract the module later.

## Checklist when designing the public API
1. Start closed: everything in `internal`, and only promote what a real consumer needs today.
2. Expose behavior (`approveOrder(id)`) instead of raw data (`setStatus`).
3. Never expose a JPA entity, a `Repository`, `Page<Entity>` or internal state enums. Use `record` DTOs shaped for the consumer.
4. Do not leak the database model: column names, internal sequential IDs if an alternative exists, technical flags.
5. Prefer opaque IDs (UUID) at the boundaries.
6. One extra field in a contract is cheap to add and expensive to remove; when in doubt, leave it out.
7. Document the contract (OpenAPI for HTTP, AsyncAPI or versioned event classes).

## Signs of a leak
- A consumer needs to understand internal rules to use the API.
- An internal change forced a change in another module.
- A public DTO mirrors the entity field by field.

## Expected output
When proposing an API, list: exposed operations, DTOs (with fields), published events, and what was deliberately hidden.
