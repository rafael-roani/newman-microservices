---
name: ms-api-rest-spring
description: "Designs and implements HTTP/REST APIs between services and for clients with Spring Boot following Newman's principles: explicit interface, technology-agnostic, simple for the consumer, without leaking implementation. Use whenever the user creates a controller, endpoint, HTTP client (RestClient/Feign), or defines payloads or API errors."
---

# REST APIs with Spring

Base: ch. 5, "Looking for the Ideal Technology" (p. 158-160) and "REST" (p. 165-172); comparison with RPC (p. 161) and GraphQL (p. 172).

## Principles
1. Favor backward compatibility (adding without breaking).
2. Explicit interface: OpenAPI contract, generated or written, published alongside the service.
3. Technology-agnostic: no Java types or Java serialization in the contract; JSON with simple types.
4. Simple for the consumer: resources named after the domain, predictable errors.
5. Hide the implementation: own DTOs, never entities.

## Implementation pattern
- Thin controllers; rules live in the module's application service.
- Input and output DTOs as `record` with Bean Validation.
- Errors with `ProblemDetail` (RFC 9457) via `@RestControllerAdvice`; stable business error codes in a dedicated field.
- Explicit pagination; never return `Page<Entity>`.
- Version in the path (`/v1/`) only when a breaking change is unavoidable; see `ms-contract-evolution`.
- Operations that create resources accept `Idempotency-Key` (`ms-idempotency`).

## Clients between services
```java
@Bean @LoadBalanced RestClient.Builder lbRestClientBuilder() { return RestClient.builder(); }

@Bean RestClient billingClient(@LoadBalanced RestClient.Builder b) {
    return b.baseUrl("http://billing-service").build();   // name registered in Eureka
}
```
Always with timeouts configured and Resilience4j around it (`ms-resilience`). OpenFeign also works; keep the client in the consumer's `internal` package and translate to the local model (anticorruption layer).

## When not to use REST
High-volume internal calls with a strong contract may use gRPC; aggregation for screens uses a BFF or GraphQL (`ms-ui-bff`), not the gateway.
