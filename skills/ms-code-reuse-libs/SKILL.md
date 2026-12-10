---
name: ms-code-reuse-libs
description: "Decides what can be shared between modules/services as a library and what should be duplicated, avoiding the coupling caused by excessive DRY. Use whenever the user wants to create a 'common'/'shared'/'core' module, a shared library, copy a class between services, or share DTOs/entities."
---

# Code reuse and shared libraries

Base: ch. 5, "DRY and the Perils of Code Reuse in a Microservice World" (p. 198-201).

## Rule
DRY within a module/service, yes. Between services, sharing code creates coupling: changing the library may require updating and redeploying everyone at the same time, and a library change does not reach everyone at the same moment (each one updates at its own pace).

## Can become a shared library
- Technical infrastructure without business rules: logging/tracing configuration, standard error format, security utilities, internal starters (`your-saas-starter-observability`).
- Clients generated from a contract (generated, not hand-written with rules).

## Must not become a shared library
- Domain entities, business rules, a "canonical model" of Customer/Order.
- One service's DTOs used as another service's internal model.

## If you share
- Version semantically and publish as an artifact; each service chooses when to upgrade.
- Never depend on everyone upgrading together.
- Keep the library small and focused; a "commons" library that grows without an owner is a warning sign.

## In the modular monolith
Common technical code can live in a `shared` module (Spring Modulith allows shared modules). Keep it technical; business rules there are common coupling in disguise.
