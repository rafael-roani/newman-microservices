---
description: "Creates a new module (generic or niche) in the Spring Modulith modular monolith"
argument-hint: "<module-name> [generic|niche] [description]"
---

Create the module `$ARGUMENTS` in the modular monolith.

1. If the module's domain is not clear, run a short session with the `ms-event-storming` skill before generating code.
2. Follow `ms-modular-monolith-spring` and `ms-information-hiding`: the module's root package has the public API (interface), `record` DTOs and public events; everything else goes in `internal`.
3. If it is a niche module, follow `ms-pluggable-modules`: depend only on the APIs and events of the generic modules, use extension points, and sit behind `@ConditionalOnProperty(prefix = "modules", name = "<name>.active")`.
4. Create `package-info.java` with `@ApplicationModule` and `allowedDependencies`.
5. Create a Flyway migration in `db/migration/<module>` with its own schema.
6. Create a basic `@ApplicationModuleTest` and make sure `ModularityTests` stays green.
7. Update `docs/services.md` (module, owner, API, events).
Show the tree of files created at the end.
