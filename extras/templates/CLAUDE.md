# Project: <SaaS name>

SaaS in Java + Spring Boot built as a **modular monolith (Spring Modulith)**, ready to extract microservices incrementally. Architecture reference: *Building Microservices* (2nd ed., Sam Newman), applied through the `ms-*` skills of the `newman-microservices` plugin.

## Fixed decisions
- Modular monolith first. Extract a module only with an explicit goal (`/ms-assess-extraction`).
- Eureka (discovery) and Spring Cloud Gateway (edge) come in from the second deployable.
- One schema and one Flyway migrations folder per module; joins and FKs between modules are forbidden.
- Communication between modules: the module's public API (synchronous) or events with `@ApplicationModuleListener` (asynchronous), with the event publication registry active.
- Processes across modules = sagas, never distributed transactions.

## Modules
| Module | Type | Responsibility | Owner |
| --- | --- | --- | --- |
| identity | generic | users and profiles | |
| security | generic | authorization, policies, audit | |
| notifications | generic | delivery through pluggable channels | |
| <niche> | niche | ... | |

## Rules for Claude
- Before creating a class, decide its module and whether it is public or `internal`.
- Never import `..internal..` from another module; never expose a JPA entity outside its module.
- Every remote call has a timeout, a safe retry and a circuit breaker.
- Every event consumer is idempotent.
- Changed a public contract? Run `/ms-change-contract` first.
- `ModularityTests` must stay green.
- A relevant architecture decision becomes an ADR (`/ms-adr`).

## Useful commands
- Build and tests: `./mvnw verify` (adjust for Gradle if needed)
- Modularity test: `./mvnw test -Dtest=ModularityTests`
- Local environment: `docker compose up -d`
