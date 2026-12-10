---
description: "Generates the Eureka (discovery-server) and Spring Cloud Gateway infrastructure, with routes for the monolith and services"
argument-hint: "[services separated by commas]"
---

Set up the edge and discovery infrastructure for: $ARGUMENTS

1. Follow `ms-service-discovery-eureka` and `ms-api-gateway-spring`. First check the project's Spring Boot version and use the matching `spring-cloud-dependencies` BOM; use the artifact names and property prefixes that are correct for that Gateway version.
2. Create the `discovery-server` and `gateway` projects (in the same repository, each with its own build).
3. Configure the monolith and each service as a Eureka client (`spring.application.name`, a real health check).
4. Routes: service-specific ones first, the general route to the monolith last (strangler fig).
5. Gateway: JWT validation with token pass-through, CORS only at the edge, timeouts per route, trace IDs.
6. Create or update `docker-compose.yml` with discovery, gateway, monolith, services and databases, with healthchecks.
7. If the project runs on Kubernetes, warn that Eureka may be dispensable and ask before proceeding.
