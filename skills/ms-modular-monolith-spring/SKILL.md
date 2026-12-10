---
name: ms-modular-monolith-spring
description: "Structures and maintains the modular monolith in Java/Spring Boot with Spring Modulith (packages per module, public API vs internal, events between modules, schema per module, verification tests). Use whenever the user creates/organizes modules or packages, asks where to put a class, configures Spring Modulith, or when a module's code accesses classes or tables of another module."
---

# Modular monolith with Spring Boot + Spring Modulith

Base: ch. 1, "The Modular Monolith" (p. 34-35). Newman points to the modular monolith as an excellent choice for many organizations, and warns that its weak point is usually the **database not being split** like the code, which makes later extraction harder. This project solves that from the start.

## Package structure
```
com.<org>.<app>
 ├─ Application.java
 ├─ identity/            <- generic module (users)
 │   ├─ IdentityApi.java       (public API: interface/facade)
 │   ├─ UserCreated.java       (public event)
 │   ├─ dto/                   (public DTOs, records)
 │   └─ internal/              (EVERYTHING else: entities, repos, services)
 ├─ security/
 ├─ notifications/
 └─ <niche>/               <- pluggable niche modules
```
Rules:
- Each package directly below the root package is a module (Spring Modulith convention).
- Other modules may only use the module's root package (API + events + dto). `internal` is private.
- JPA entities never leave the module. Expose `record` DTOs.
- To expose an extra subpackage, use `@NamedInterface` in `package-info.java`.
- Declare allowed dependencies with `@ApplicationModule(allowedDependencies = {...})` in the module's `package-info.java`.

## Mandatory verification (test)
```java
class ModularityTests {
    ApplicationModules modules = ApplicationModules.of(Application.class);
    @Test void verifies() { modules.verify(); }              // cycles and access to internal
    @Test void documents() { new Documenter(modules).writeDocumentation(); }
}
```
This test runs in CI. If it breaks, a boundary was violated; fix the design, not the test.

## Communication between modules
- Synchronous query: call the other module's public API (Java interface).
- Reacting to facts: publish an event (`ApplicationEventPublisher`) and listen with `@ApplicationModuleListener` (asynchronous, transactional, new transaction).
- Enable the event publication registry (`spring-modulith-starter-jpa` or jdbc) so events are not lost if a listener fails. This also prepares externalization to Kafka/RabbitMQ (`@Externalized`) when the module becomes a service.

## Database per module
- One schema (or table prefix) per module; Flyway migrations separated per module (`db/migration/<module>`).
- Forbidden: join, FK or query between schemas of different modules. Need the data? Fetch it through the API or keep a local copy fed by events.
- One database user per module, if possible, with permission only on its own schema (prepares the physical separation).

## Module tests
Use `@ApplicationModuleTest` to start only the module and its direct dependencies; use `Scenario` to test event publication/consumption.

## When reviewing code
Flag: an import of `..internal..` from another module, a JPA entity in a public signature, `@Transactional` spanning modules, one module's repository injected into another, a module's table referenced in SQL of another.

Check artifact names and versions on start.spring.io / the Spring Modulith site for the Spring Boot version in use.
