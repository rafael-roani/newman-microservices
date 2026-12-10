---
name: ms-coupling-cohesion
description: "Diagnoses and fixes coupling between modules/services using Newman's classification (domain, pass-through, common, content) and assesses cohesion. Use when reviewing architecture, when a change 'leaks' into several modules, when there is a shared table/library, objects passed through between services, or when asked to 'reduce coupling'."
---

# Coupling and cohesion

Base: ch. 2, "Coupling", "Cohesion" and "Types of Coupling" (p. 60-77).

## General rule
High cohesion: what changes together stays together. Low coupling: changing one module rarely forces changing another. The four types below go from the most acceptable to the most dangerous.

## 1. Domain coupling (acceptable, minimize)
One module uses functionality of another (Order calls Inventory). Unavoidable. Mitigate: small interface, pass only what is needed, prefer events when the caller does not need the response.

## 2. Pass-through coupling
A module receives data only to pass it on to another module further down. A change in the final format forces a change in the intermediary.
Fixes: call the destination directly; or the intermediary accepts the data as an opaque blob; or the intermediary hides the destination's need (builds the data itself).

## 3. Common coupling
Several modules read/write the same shared data (table, cache, file, config). Nobody owns it; changing the schema breaks everyone.
Fixes: elect one owner of the data; the others access it via API or events; state transitions validated only by the owner (state machine in the owner).

## 4. Content coupling (always avoid)
One module changes the internal state of another directly (e.g. an UPDATE on another module's table, using another module's repository). Breaks information hiding.
Fix: replace it with a call to the owner's API, which validates the change.

## How to diagnose in Java/Spring code
- Imports crossing `internal` -> content/common (the `ApplicationModules.verify()` test catches it).
- SQL/JPQL citing a table of another schema -> common or content.
- DTO that crosses 3+ modules unchanged -> pass-through.
- "shared-model" library with entities used by everyone -> common (see `ms-code-reuse-libs`).
- Commits that always touch the same 2 modules together -> wrong cohesion; they may be a single module.

## Output
Table: `source -> target | type | evidence (file:line) | proposed fix | effort`. Sort by type, from most dangerous (content) to least.
