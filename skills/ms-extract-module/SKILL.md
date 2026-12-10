---
name: ms-extract-module
description: "Plans and executes the incremental extraction of a module from the modular monolith into a Spring Boot microservice (strangler fig, parallel run, feature toggle, code-first vs data-first). Use whenever the user wants to 'take a module out of the monolith', 'turn it into a service', migrate functionality, or plan the first extraction."
---

# Extract a module into a microservice

Base: ch. 3, "Splitting the Monolith" (p. 101-120): having a goal, migrating incrementally, the monolith is rarely the enemy, what to separate first, decomposition by layer (code first vs data first) and useful patterns (strangler fig, parallel run, feature toggle).

## Before starting
- Confirm the goal (skill `ms-decide-microservices`). Without a goal, stop.
- Choose the candidate by balancing **ease** (few incoming dependencies, data already isolated) and **benefit** (the goal). An easy module with no benefit only serves as a first learning exercise; say so explicitly.
- The `ApplicationModules.verify()` test must be green for the module: no access to others' `internal`, no shared table.

## Plan in small slices (each deployable and reversible)
1. **Isolate data inside the monolith**: exclusive schema, no cross-module joins (`ms-data-decomposition`).
2. **Durable events**: Spring Modulith's event publication registry enabled; the module's public events defined and versioned.
3. **New service**: new Spring Boot project with the module's code; registers in Eureka; its own database (a copy of the schema).
4. **Strangler fig at the edge**: a route in Spring Cloud Gateway sending the module's path (`/api/notifications/**`) to `lb://notifications-service`; the rest stays in the monolith. Reverting = switching the route back.
5. **Internal calls**: in the monolith, the implementation of the module's public API becomes an HTTP client (RestClient/OpenFeign with load balancer), or consumption becomes an externalized event (Kafka/RabbitMQ). Callers do not change, because they depended on the interface.
6. **Feature toggle** to switch between local and remote implementation during the transition.
7. **Parallel run** (optional, for critical logic): run local and remote, compare results, serve the local one until the new one is trusted.
8. **Migrate data** and cut writes to the old schema; then remove the monolith's code.

## Code order vs data order
- Code first: quick gain, but the data risk is left for later.
- Data first: solves the hardest part early (joins, integrity, transactions). Prefer it when it is unclear whether the data separation is feasible.

## Expected output
Numbered plan with, for each step: the change, how to validate it, how to revert it, and what to watch in production (`ms-observability`).
