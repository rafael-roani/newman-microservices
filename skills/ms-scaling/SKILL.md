---
name: ms-scaling
description: "Chooses how to scale a module/service along Newman's four axes: vertical, horizontal duplication, data partitioning and functional decomposition, starting with the simplest. Use when the user talks about performance, load, bottlenecks, scaling, autoscaling, sharding or 'will the system handle it?'."
---

# Scaling

Base: ch. 13 (p. 520-559): the four axes (vertical, horizontal duplication, data partitioning, functional decomposition), combining models, starting small, caching, autoscaling and "starting over".

## Recommended order (from cheapest to most expensive)
| Axis | When | Cost |
| --- | --- | --- |
| Vertical (bigger machine) | CPU/memory bottleneck, quick fix | Low; has a ceiling |
| Horizontal duplication (more instances) | Stateless service behind a load balancer | Requires state outside the instance (session, local cache) |
| Data partitioning (by tenant, by key) | Database is the bottleneck | High: routing, rebalancing, cross-partition queries |
| Functional decomposition (extract a service) | One part has a different load profile | High: everything that comes with microservices |

## Rules
- Measure first (`ms-observability`): find the real bottleneck.
- Start small and with the simplest axis that solves the problem.
- Read replicas for read load; queues to smooth write spikes.
- For a multi-tenant SaaS: partitioning by tenant is a natural path when a single database cannot cope; design `tenant_id` into every table from the start.
- Autoscaling: by a load metric (CPU, queue, requests) with minimum/maximum limits; watch the database, which does not scale along with it.
- If the current architecture cannot handle 10x, accept that a redesign may be needed; do not overprovision for a scale that may never come.

## Output
Identified bottleneck (with evidence), chosen axis, required changes and how to measure the gain.
