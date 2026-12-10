---
name: ms-communication-styles
description: "Chooses the communication style between modules/services: synchronous blocking, asynchronous non-blocking, request-response, event-driven or shared data. Use whenever the user is connecting two modules/services, asks 'REST or messaging?', 'call directly or publish an event?', or designs an integration."
---

# Communication styles

Base: ch. 4 in full (p. 121-155).

## First: a remote call is not a local call
When you leave the process you gain latency, serialization, partial failures and different versions of the interface. Do not design a remote API as if it were a "chatty" local method (p. 121-125).

## Decision matrix
| Situation | Style | In Spring |
| --- | --- | --- |
| I need the answer to continue and the other side is fast | Synchronous request-response | Monolith: the module's Java API. Services: RestClient/OpenFeign + LoadBalancer (Eureka) |
| I need a response but the processing is long | Asynchronous request-response | Command on a queue + response on a queue or callback; or 202 Accepted + status query |
| I want to announce that something happened; I do not know or care who reacts | Event-driven | Monolith: Spring Modulith events. Services: Kafka/RabbitMQ |
| Large volume of data for batch processing | Shared data (file, data lake) | Export to storage or a reporting database, with a defined owner |

## Cautions by style
- **Synchronous**: creates temporal coupling; long chains (A->B->C->D) add up latency and failures. Always with timeout and circuit breaker (`ms-resilience`).
- **Events**: the emitter does not know who consumes; more decoupled, but the flow becomes implicit and needs tracing and correlation. Consumers must be idempotent (`ms-idempotency`).
- **Shared data**: only with a clear data owner and documented format; never becomes shared writing.
- It is normal to mix styles in the same system; choose per interaction, not per system.

## Output
For each interaction: source, target, style, reason, technology, failure handling.
