---
name: ms-api-gateway-spring
description: "Configures Spring Cloud Gateway as the entry point (north-south) with routes via Eureka, authentication at the edge, rate limiting and CORS, avoiding the misuses Newman describes (aggregation, business logic, protocol rewriting, east-west traffic). Use whenever the user mentions gateway, routes, edge, API entry point, CORS, rate limit or strangler fig at the edge."
---

# API Gateway with Spring Cloud Gateway

Base: ch. 5, "Service Meshes and API Gateways" (p. 207-217). The gateway serves north-south traffic (from outside in): mapping external requests to services, authentication, API keys, rate limiting, logs. Newman warns against gateways that do too much: aggregating calls with conditional logic, protocol rewriting, and use for internal calls between services. Aggregation for screens goes to BFF/GraphQL (ch. 14); business processes go to a saga (ch. 6).

## Artifact and properties (recent versions)
From Spring Cloud 2025.0 the names changed:
- reactive: `spring-cloud-starter-gateway-server-webflux`, properties under `spring.cloud.gateway.server.webflux.*`
- servlet: `spring-cloud-starter-gateway-server-webmvc`, properties under `spring.cloud.gateway.server.webmvc.*`
Old tutorials with `spring.cloud.gateway.routes` no longer work in these versions (the property is simply not applied). Check the documentation for the version in use.

## Example (webflux + Eureka)
```yaml
spring:
  application.name: gateway
  cloud.gateway.server.webflux:
    routes:
      - id: notifications
        uri: lb://notifications-service
        predicates: [ Path=/api/notifications/** ]
      - id: monolith
        uri: lb://saas-monolith
        predicates: [ Path=/api/** ]       # default route last (strangler fig)
```
The order matters: specific routes before the monolith's general route.

## Allowed responsibilities
- Routing and strangler fig.
- Token validation (OAuth2 Resource Server) and propagating the JWT downstream (`ms-authn-authz`).
- Rate limiting, CORS (only at the gateway, to avoid duplicate headers), size limits, correlation/trace IDs.

## Forbidden at the gateway
- Calling several services and assembling a response with business rules.
- Rules specific to one service (gateway behaviour must be generic).
- Being the mandatory path for service-to-service calls.

## Operation
The gateway is a single point of failure: two or more instances, health checks, per-route timeouts, per-route metrics.
