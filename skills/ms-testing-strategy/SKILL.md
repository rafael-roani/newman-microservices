---
name: ms-testing-strategy
description: "Defines the testing strategy for modular monoliths and microservices: unit tests, module/service tests with Testcontainers and WireMock, few end-to-end tests, production testing and non-functional tests. Use whenever the user writes tests, asks how to test integration between modules/services, builds an E2E suite, or when the suite is slow/unstable."
---

# Testing strategy

Base: ch. 9 (p. 349-383): test scope (unit, service, end-to-end), stubs x mocks, problems with E2E tests (unstable, slow, "metaversion", lack of independent testability), contracts, developer experience, testing in production and multi-functional tests.

## Pyramid for this project
1. **Unit** (many, milliseconds): domain rules, aggregates, policies. No Spring.
2. **Module/service** (some per module): `@ApplicationModuleTest` in the monolith; `@SpringBootTest` + Testcontainers (Postgres, Kafka/RabbitMQ) in the service; external dependencies with **stubs** (WireMock) instead of mocks with strict verification.
3. **Contract** between consumer and producer (`ms-contract-testing`): replaces most of the E2E.
4. **End-to-end** (very few): only critical journeys, for example sign-up -> subscription -> charge.

## Rules for E2E
- An unstable test is removed or fixed right away; never "run it again until it passes".
- A small set, with a defined owner.
- Do not require "tested together" versions of all services to release a deploy (this defeats independent deployment).

## In production
- Smoke tests after deploy; synthetic transactions (`ms-observability`, semantic monitoring).
- Prefer reducing recovery time (MTTR) over trying to eliminate failures with more pre-production tests.

## Non-functional
- Performance: Gatling/k6 on a critical flow, with a defined latency target.
- Robustness: take down a dependency in a test and verify degradation (Testcontainers + Toxiproxy).

## Output
For the functionality at hand: list of tests per level, tools, what is stubbed and what runs for real.
