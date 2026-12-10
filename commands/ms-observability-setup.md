---
description: "Sets up structured logs, metrics, tracing and basic alerts in the monolith or a service"
argument-hint: "[module or service]"
---

Set up observability in `$ARGUMENTS` (or in the whole project) following `ms-observability`:
structured logging with traceId, Micrometer + Prometheus, Micrometer Tracing with OTLP export, business metrics of the modules, and a draft of SLOs and alerts for the critical journeys. If the collection stack (Grafana/Tempo/Loki/Prometheus) does not exist, add it to `docker-compose.yml` for local use.
