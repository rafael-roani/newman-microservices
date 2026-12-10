---
name: ms-cap-consistency
description: "Decides between consistency and availability (CAP) per feature when data is replicated or distributed across modules/services, and defines where to accept eventual consistency. Use when the user asks about stale data, replicas, cache, event-driven projections, 'does the data need to be up to date right now?', or read-after-write."
---

# CAP and consistency

Base: ch. 12, "CAP Theorem" (p. 506-512): under a network partition, one chooses between consistency and availability. It is not all-or-nothing, the choice can vary per feature, and the real world is already eventually consistent.

## How to decide per feature
Ask: "if this data is a few seconds out of date, what happens?"
- Nothing serious (catalog, counters, dashboards, notifications) -> **AP**: accept eventual consistency, prefer to respond.
- Real loss (balance, credit limit, stock at checkout, revoked permission) -> **CP** at that point: query the data owner, or refuse the operation if it cannot confirm.

## Patterns in this project
- Local projections from events are AP by definition: show "updated at" when it matters.
- Writes always go to the data owner (locally consistent); reads in other modules may be eventual.
- The user's own read-after-write: read from the owner right after the write, or return the new state in the response.
- Compensation (saga) is the mechanism to correct decisions made with eventual data.

## Output
Table: `feature | data | tolerance to delay | choice (AP/CP) | mechanism`.
