---
name: ms-data-decomposition
description: "Splits data by module/service: own schema, removal of cross-module joins and FKs, integrity without FK, transactions that span modules, and the reporting database. Use whenever a table is used by more than one module, a query joins across areas, an FK points to another module's table, or a report needs data that crosses modules."
---

# Data decomposition

Base: ch. 3, "Data Decomposition Concerns" (p. 112-120) and ch. 1, "Owning Their Own State" (p. 24).

## Rules
- Each module/service is the sole owner of its state. Nobody reads or writes another's tables.
- A join across data of different modules becomes either: a call to the owner's API (fetching several IDs at once, not N+1) or a local read-only copy fed by events.
- Foreign keys across schemas disappear. Integrity becomes the code's responsibility: validate existence via API on creation, tolerate a reference that is gone (e.g. show "item unavailable"), or block deletion while in use (soft delete, a "deactivated" event).

## Performance
Replacing a join with calls increases latency. Mitigate with: batch lookup (`GET /products?ids=...`), local cache of data that changes little, or a local projection fed by events.

## Transactions
If an operation needed a transaction spanning two modules, it is now a business flow: model it as a saga (`ms-sagas`). Do not use XA/2PC.

## Reports
Reports that cross modules do not read the operational databases. Use a **reporting database** fed by events or exports, with its own schema for reading. This way the modules' internal schemas stay free to change.

## Spring/JPA in practice
- One Flyway folder per module, with `schemas` configured per module.
- References between aggregates of different modules: `UUID`, never `@ManyToOne`.
- Local projection: entity `ProductSummary` maintained by an `@ApplicationModuleListener` on `ProductChanged`.

## Output
List of cross-cutting data dependencies found and, for each, the chosen strategy (API, event projection, saga, reporting database) and its impact.
