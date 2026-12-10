---
description: "Runs a guided Event Storming to discover events, aggregates and bounded contexts"
argument-hint: "<feature or domain>"
---

Run an Event Storming on: $ARGUMENTS

Follow the `ms-event-storming` skill. Ask the user questions in short blocks (at most 5 at a time). Do not invent business rules: record them as open points.
At the end, save the result to `docs/domain/<topic>-event-storming.md` and propose the mapping to modules (`ms-ddd-bounded-contexts`).
