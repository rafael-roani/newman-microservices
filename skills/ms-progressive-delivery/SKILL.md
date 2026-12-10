---
name: ms-progressive-delivery
description: "Separates deploy from release with feature toggles, canary, blue-green and parallel run in Spring. Use whenever the user wants to release functionality gradually, test in production safely, enable a module per client/tenant, or reduce the risk of a deploy."
---

# Progressive delivery

Base: ch. 8, "Progressive Delivery" (p. 341-346): separating deploy from release, feature toggles, canary and parallel run; ch. 3 (p. 111-112) for the use of these techniques in migration.

## Separate deploy from release
Code can be in production switched off. Turning it on is a business decision, reversible without a new deploy.

## Feature toggles in Spring
- Simple: `@ConditionalOnProperty` to enable whole modules (requires restart).
- At runtime and per tenant: a flag library (e.g. Togglz, Unleash, OpenFeature) queried at the decision point.
- Every flag has an owner and a date to be removed; a forgotten flag becomes technical debt.

## Canary
Send a fraction of traffic to the new version (weights per route in Spring Cloud Gateway with the `Weight` predicate, or via the orchestrator) and compare errors/latency before increasing. Define the rollback criterion beforehand.

## Parallel run
Run the old and new implementation with the same input, serve the old one and compare results (divergence log/metric). Ideal for critical rules (tax calculation, billing) and for validating an extracted module.

## Output
Release plan: flag/weight, steps (1% -> 10% -> 50% -> 100%), metrics observed at each step, criterion to advance and criterion to roll back.
