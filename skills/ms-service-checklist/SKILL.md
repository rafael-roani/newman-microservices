---
name: ms-service-checklist
description: "Readiness checklist for creating a new module or putting an extracted service into production, covering all the book's themes (boundary, data, contracts, communication, testing, build, deploy, observability, security, resilience, owner). Use before creating a new module/service, before the first deploy of a service, or when the user asks 'check whether this is ready for production'."
---

# Readiness checklist (module or service)

Base: Afterword, "Bringing It All Together" (p. 673-686), which revisits the book's themes; each item points to the matching skill.

## Boundary and domain
- [ ] Clear purpose for existing separately (`ms-decide-microservices`)
- [ ] Language and aggregates defined (`ms-ddd-bounded-contexts`)
- [ ] Minimal public API; nothing from `internal` exposed (`ms-information-hiding`)
- [ ] No content/common coupling (`ms-coupling-cohesion`)

## Data
- [ ] Own schema, own migrations, no cross-service joins/FKs (`ms-data-decomposition`)
- [ ] Multi-module processes modeled as a saga (`ms-sagas`)

## Communication and contracts
- [ ] Style chosen per interaction (`ms-communication-styles`)
- [ ] OpenAPI/events documented and versioned (`ms-schemas-documentation`)
- [ ] Idempotent consumers (`ms-idempotency`)
- [ ] Contract tests with consumers (`ms-contract-testing`)

## Delivery
- [ ] Own pipeline, single artifact promoted (`ms-build-pipeline`)
- [ ] Container, healthchecks, graceful shutdown, backward-compatible migrations (`ms-deploy-containers`)
- [ ] Release with toggle/canary when risky (`ms-progressive-delivery`)
- [ ] Registration in Eureka and a route in the gateway, if it is a service (`ms-service-discovery-eureka`, `ms-api-gateway-spring`)

## Operations
- [ ] Structured logs, metrics, tracing, SLO and alerts (`ms-observability`)
- [ ] Timeouts, retries, circuit breaker, degradation defined (`ms-resilience`)
- [ ] Authentication/authorization and secrets outside the code (`ms-authn-authz`, `ms-security`)
- [ ] Owner defined and documented (`ms-ownership-conway`)

## How to use
Go through the checklist against the real code (not assumptions); for each item, mark OK, missing or not applicable, with evidence (file) and an action for the missing ones.
