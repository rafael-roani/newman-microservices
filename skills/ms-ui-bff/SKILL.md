---
name: ms-ui-bff
description: "Organizes the interface layer and its integration with services: backend for frontend (BFF), central aggregator gateway (and why to avoid it), GraphQL, micro frontends and decomposition by page/widget. Use whenever the user builds a front end (Next.js, React, mobile) that consumes several modules/services, needs to aggregate data for a screen, or talks about BFF/micro frontends."
---

# User interfaces and BFF

Base: ch. 14 (p. 561-602): ownership models, the front-end monolith, micro frontends, decomposition by page and by widget, central aggregator gateway, BFF and GraphQL.

## Aggregation for screens
- **Avoid** a central aggregator gateway with the rules of every screen: it becomes a bottleneck for change and mixes the concerns of different clients.
- **BFF**: one backend per type of experience (web, mobile), owning the aggregation and the format for that interface. Keeps the gateway generic.
- **GraphQL**: an alternative when many screens need different combinations of the same data.
- Aggregation that is a business process (with rules and steps) is not a BFF: it is a saga or a domain service.

## In this project (Spring + separate front end)
- Monolith phase: the monolith itself exposes screen-oriented endpoints in a `web`/`bff` package that call the public APIs of the modules.
- Services phase: a `bff-web` service (Spring) behind the gateway, calling services via Eureka; mobile gets its own if its format diverges.
- The BFF holds no domain state and no business rules; it only composes, adapts and caches.

## Front end
- A front-end monolith is the default for a small team.
- Micro frontends (per page or widget) only when different teams need to publish parts of the UI independently; they carry a cost in visual consistency and performance.

## Output
For the screen/journey: required calls, where to aggregate (BFF/GraphQL/service), the response contract for the screen and handling of partial failure (show what is available).
