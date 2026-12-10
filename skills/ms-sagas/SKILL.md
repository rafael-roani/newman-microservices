---
name: ms-sagas
description: "Models and implements sagas (orchestrated or choreographed) for business processes that cross modules/services, with compensations and failure handling, instead of distributed transactions. Use whenever an operation must change data in more than one module/service, when the user talks about distributed transactions, 2PC, rollback across services, order/payment/subscription flows, or compensation."
---

# Sagas

Base: ch. 6, "Workflow" (p. 223-248): limits of ACID transactions when data is split, why to avoid two-phase commit, sagas, failure modes (forward and backward recovery), compensation, orchestration x choreography.

## Rule
Do not use 2PC/XA between services. A process that crosses domains is a **saga**: a sequence of local transactions, each in a single module/service, with compensating actions to semantically undo what was already done.

## Design before coding
1. List the steps, the owner of each one and the local transaction.
2. For each step: a compensation (e.g. `ReserveStock` -> `ReleaseStock`). A compensation is a new business action, not a rollback; it may be imperfect (an email already sent does not come back, another one is sent).
3. Place the steps most likely to fail **as early as possible**, and the irreversible ones (charge, send) as late as possible.
4. Decide per step: backward recovery (compensate) or forward recovery (retry until it succeeds).
5. Define the saga state visible to the user (`PENDING`, `CONFIRMED`, `CANCELLED`).

## Orchestrated x choreographed
| | Orchestrated | Choreographed |
| --- | --- | --- |
| How | An orchestrator sends commands and tracks the state | Each participant reacts to events and publishes its own |
| Advantage | Explicit flow, easy to understand and monitor | Lower coupling, no central point |
| Risk | Orchestrator becomes a "god" with the logic of the others | Implicit flow, hard to know the state |
| Use when | Flow with many steps, one clear owner | Few steps, independent teams/modules |
For choreography, generate a correlation ID and project the saga state from the events so you can answer "where did it stop?".

## In Spring (this project)
- Orchestrator = application service in the module that owns the process, with a persisted `SagaXxx` entity (state + current step), advancing through `@ApplicationModuleListener` on responses/events.
- Choreography = listeners in each module reacting to public events.
- Each step idempotent (`ms-idempotency`); timeouts for steps that do not respond, with a job that resumes or compensates stalled sagas.
- Tracing with the same trace/correlation id from start to end.

## Output
Table of steps: `step | owner | local transaction | event/command | compensation | recovery (forward/backward)` + saga state diagram.
