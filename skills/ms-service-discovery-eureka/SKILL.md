---
name: ms-service-discovery-eureka
description: "Configures service discovery with Spring Cloud Netflix Eureka (server, clients, health, calls through the load balancer) and decides when it is needed. Use whenever the user mentions Eureka, service discovery, service registry, service names, or is bringing up the second deployable."
---

# Service discovery with Eureka

Base: ch. 5, "Service Discovery" (p. 201-207). Newman compares DNS, dynamic registries (ZooKeeper, Consul, etcd/Kubernetes) and reminds us to expose this information to humans too. The book does not cover Eureka specifically; it fills the role of a dynamic registry in the Spring Cloud ecosystem.

## Important clarification
- **Eureka = service registry and discovery.** Services register themselves and look up where the others are.
- **Gateway = Spring Cloud Gateway**, which uses Eureka to route (`lb://service-name`). These are two different components.

## When to use
- Only from the second deployable onward. In the modular monolith there is nothing to discover.
- In Kubernetes, the cluster's own Service/DNS already resolves discovery; Eureka becomes redundant. Evaluate before keeping both.
- Outside Kubernetes (VMs, Docker Compose, simple PaaS), Eureka is a reasonable choice.

## Server
Project `discovery-server` with `spring-cloud-starter-netflix-eureka-server` and `@EnableEurekaServer`.
```yaml
server.port: 8761
eureka:
  client:
    register-with-eureka: false
    fetch-registry: false
```
In production: at least 2 instances with peer replication, or accept the risk and have a local cache in the clients.

## Clients
`spring-cloud-starter-netflix-eureka-client` + Actuator.
```yaml
spring.application.name: billing-service   # this is the discovery name
eureka.client.service-url.defaultZone: http://discovery:8761/eureka
eureka.instance.prefer-ip-address: true
management.endpoints.web.exposure.include: health,info
```
- Calls: `@LoadBalanced` RestClient/WebClient or OpenFeign with `@FeignClient(name="billing-service")`.
- Real health check (database, broker) so the instance leaves the registry when it is unhealthy.

## Humans too
Expose the list of services and versions (Eureka dashboard protected, `/actuator/info` with version and commit).

## Versions
Use the `spring-cloud-dependencies` BOM compatible with your Spring Boot version (check the compatibility table on the Spring Cloud site).
