---
name: ms-cache
description: "Designs caching in Spring (Caffeine, Redis, HTTP caching) for performance, scale and robustness: where to cache (client, server, request), invalidation (TTL, events), freshness and risks. Use whenever the user adds @Cacheable, Redis, HTTP cache, or wants to reduce calls/latency between services."
---

# Cache

Base: ch. 13, "Caching" (p. 539-556): caching for performance, scale and robustness; where to cache; invalidation (TTL, notification, write-through, write-behind); the golden rule; freshness vs. optimization; cache poisoning.

## Golden rule (Newman)
Cache in as few places as possible. Each cache layer adds freshness delay and makes it harder to understand why a piece of data is stale.

## Where
- **On the client** (the consumer keeps the remote service's response): reduces network calls and gives robustness if the producer goes down. Spring Cache + local Caffeine, with TTL.
- **On the server** (the producer keeps an expensive result): invisible to consumers; good for heavy calculations and queries.
- **Per request**: memoize within a request to avoid repeating the same call.
- **Shared (Redis)**: when several instances need the same cache. Careful not to turn it into common coupling between services (each service has its own namespace).

## Invalidation
- TTL: simple; define it by how much delay the business tolerates (`ms-cap-consistency`).
- By event: a listener for `ProductChanged` removes or updates the key; fresher, more complex.
- HTTP: `Cache-Control`, `ETag`/`If-None-Match` for HTTP consumers.

## Cautions
- Never cache per-user or per-tenant data under a key without the user/tenant (leaks between clients).
- Poisoning: a wrong `Cache-Control` can keep old responses stuck in caches you do not control; review headers.
- Caching does not replace fixing a slow query.

## Output
For each cache: what, where, key (including tenant), TTL/invalidation, maximum size and hit-rate metric.
