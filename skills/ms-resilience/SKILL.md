---
name: ms-resilience
description: "Applies stability patterns with Resilience4j/Spring: timeouts, retries with backoff, bulkheads, circuit breakers, isolation, redundancy and graceful degradation of functionality. Use whenever there is a remote call (HTTP, database, broker, third-party API), or when the user talks about cascading failures, slowness, unavailability, fallback or resilience."
---

# Resilience

Base: ch. 12 (p. 481-505): what resilience is (robustness, recovery, graceful extensibility, adaptability), failure is everywhere, how much is too much, degrading functionality and stability patterns.

## First: decide what to degrade
For each dependency, answer: if it goes down, does the functionality stop, degrade or ignore it? E.g. recommendations down -> show the default list; notifications down -> queue and move on; payment down -> fail with a clear message. This is a business decision; ask the user.

## Patterns (all mandatory on a remote call)
- **Timeout** on every call: connect and read, explicitly configured (RestClient with `JdkClientHttpRequestFactory`/`HttpClient` with timeouts; JDBC/Hikari with `connectionTimeout`). Without a timeout, one slow dependency brings down the caller.
- **Retry** only for transient failures and idempotent operations, with few attempts, exponential backoff and jitter. Retries + timeouts add up: check that the total fits the time the user is willing to wait.
- **Circuit breaker**: opens after a failure rate, fails fast, tests again (half-open). Fallback consistent with the degradation decision.
- **Bulkhead**: concurrency limit/pool separated per dependency, so a slow one does not exhaust the threads of all.
- **Isolation and redundancy**: several instances, in different zones when possible; a queue between producer and consumer absorbs spikes.
- **Idempotency** to make retries safe (`ms-idempotency`).

## Resilience4j (Spring Boot)
```java
@CircuitBreaker(name = "billing", fallbackMethod = "billingUnavailable")
@Retry(name = "billing")
@Bulkhead(name = "billing")
@TimeLimiter(name = "billing") // for asynchronous calls
public BillingDto fetch(UUID id) { ... }
```
Configure per instance in `resilience4j.*` in `application.yml` and export metrics through Actuator/Micrometer.

## Output
Table per dependency: `dependency | timeout | retry | circuit breaker | bulkhead | fallback/degradation | metric/alert`.
