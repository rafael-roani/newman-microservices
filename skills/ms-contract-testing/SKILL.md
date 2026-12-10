---
name: ms-contract-testing
description: "Implements consumer-driven contract tests (CDC) between Spring services with Spring Cloud Contract or Pact, including for messages. Use whenever two services integrate, when the user wants to replace E2E tests, ensure an API change does not break consumers, or talks about Pact or contracts."
---

# Contract tests (CDC)

Base: ch. 9, "Contract Tests and Consumer-Driven Contracts (CDCs)" (p. 369-373). Newman cites Pact (multi-language, with a broker for versions) and Spring Cloud Contract (suitable in a JVM-only ecosystem).

## Idea
The consumer declares what it expects from the producer; the producer runs these expectations in its own CI. If it breaks someone's contract, the producer's build fails before deployment, without needing to run both together.

## Which tool
- All Java/Spring: **Spring Cloud Contract** is direct (contracts in Groovy/YAML in the producer, stubs published to the consumer via Stub Runner).
- Front-end or another language consuming the API: **Pact** + Pact Broker (with `can-i-deploy` in the pipeline).

## Flow with Spring Cloud Contract
1. Consumer and producer agree on the contract (PR in the producer's repository).
2. Producer: plugin generates tests from the contract; a base class configures the context with sample data.
3. Producer publishes the stubs jar.
4. Consumer tests its HTTP client against the stub (`@AutoConfigureStubRunner`).
5. Messaging: message contracts validate the published event (topic/queue and payload).

## Rules
- The contract covers what the consumer uses, not the whole payload (tolerant reader).
- A broken contract is not "updated to pass" without talking to the consumer (`ms-contract-evolution`).

## Output
Contracts (files), producer base class, consumer test with stub, and pipeline step.
