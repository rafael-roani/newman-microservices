---
name: ms-domain-events
description: "Designs and implements domain events between modules/services: event content (full vs ID only), names, versioning, reliable publication with Spring Modulith and externalization to Kafka/RabbitMQ. Use whenever the user creates an event, listener, topic, queue, or integrates modules asynchronously."
---

# Domain events

Base: ch. 4, "Pattern: Event-Driven Communication", "What's in an Event?" (p. 145-154).

## What goes in the event
- **ID only** (`OrderCreated{orderId}`): small event, but every consumer goes back to fetch the rest -> more load and synchronous coupling on the emitter.
- **Full event** (relevant data at the moment of the fact): autonomous consumers, and the event becomes a historical record. Cost: the event content becomes a public contract, and sensitive data may leak.
This project's default: **full event with what the known consumers need**, without unnecessary sensitive data (if more is needed, send the ID and the authorized consumer fetches it).

## Conventions
- Past-tense name in the domain language: `SubscriptionCancelled`.
- Immutable `record` in the emitting module's public package.
- Mandatory fields: `eventId` (UUID), `occurredAt` (Instant), the aggregate ID, the event schema `version`.
- An event represents a fact; it is not a disguised command ("SendEmail" is a command).

## Reliable publication
In the modular monolith:
```java
@Transactional
public void cancel(UUID id) {
    var subscription = repo.findById(id).orElseThrow();
    subscription.cancel();
    events.publishEvent(new SubscriptionCancelled(UUID.randomUUID(), Instant.now(), id, subscription.reason(), 1));
}
// another module
@ApplicationModuleListener
void on(SubscriptionCancelled e) { ... }   // runs after commit, in a new transaction
```
With Spring Modulith's event publication registry (JPA/JDBC), unfinished events stay persisted and can be reprocessed.

When extracting to services: mark the event with `@Externalized("subscriptions.v1::#{#this.subscriptionId()}")` (topic and key) and add the Spring Modulith Kafka or AMQP starter. The same event then goes out to the broker from the registry (transactional outbox effect).

## Consumers
- Idempotent by `eventId` (`ms-idempotency`).
- Tolerant reader: ignore unknown fields (`ms-contract-evolution`).
- Repeated failure -> DLQ/retry with a limit and an alert.

## Output
For each event: name, emitter, consumers, fields, partition key, topic/queue, retry policy.
