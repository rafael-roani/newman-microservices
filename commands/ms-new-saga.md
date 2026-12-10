---
description: "Designs and implements a saga for a process that crosses modules/services"
argument-hint: "<business process name>"
---

Design the saga for: $ARGUMENTS
Use the `ms-saga-specialist` agent. First deliver the design (table of steps, compensations, Mermaid state diagram) and ask for confirmation. Only then generate the Spring code (saga state, events, idempotent listeners, resume job) and the tests with the Spring Modulith `Scenario`.
