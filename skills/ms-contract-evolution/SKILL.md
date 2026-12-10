---
name: ms-contract-evolution
description: "Evolves API and event contracts without breaking consumers: expansion changes, tolerant reader, breaking-change detection in CI, coexistence of versions, emulating the old interface and tracking usage. Use whenever the user changes or removes a field, renames an endpoint, changes an event, versions an API, or asks whether a change breaks anyone."
---

# Evolving contracts without breaking anyone

Base: ch. 5, "Handling Change Between Microservices", "Avoiding Breaking Changes" and "Managing Breaking Changes" (p. 185-198); "Structural Versus Semantic Contract Breakages" (p. 183).

## First: avoid the break
- **Expansion**: add new fields and endpoints; do not remove them or change their meaning.
- **Tolerant reader** on the consumer: read only what you use, ignore unknown ones (`spring.jackson.deserialization.fail-on-unknown-properties=false`, already the default in Boot), do not validate the whole payload.
- **Explicit interface** (OpenAPI/AsyncAPI/event classes) to compare versions.
- **Detect early**: compare the new contract with the published one in CI (e.g. openapi-diff) and run contract tests (`ms-contract-testing`).
- Remember that **semantic** breakage exists (same format, different meaning, e.g. a value switches to cents). Tools do not catch it; review does.

## If the break is unavoidable
1. **Emulate the old interface** (preferred, per Newman): the same service exposes `/v1` and `/v2`; v1 adapts to the new logic. One deployment, one codebase.
2. **Coexist service versions** (two instances, v1 and v2): avoid; fixes must go to both and routing gets complicated.
3. **Lockstep deployment** (producer and consumers together): acceptable only within the modular monolith, where everything already ships together.

## Social contract and usage tracking
- Agree a deprecation deadline with consumers and announce it.
- Track who still uses the old one: metric per endpoint/version and per client (`X-Client-Id` header, or the consumer from the token).
- Remove only when usage reaches zero.

## Events
Same rules: a new field is optional; for a break, publish `EventName` v2 in parallel (topic `.v2`) until consumers migrate.

## Output
Classify the change (`safe expansion` | `structural break` | `semantic break`), affected consumers, strategy and migration steps with deadlines.
