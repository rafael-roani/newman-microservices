---
name: ms-observability
description: "Implements observability in Spring Boot: aggregated structured logs with correlation, Micrometer metrics, distributed tracing (Micrometer Tracing/OpenTelemetry), SLOs, alerts and semantic monitoring. Use whenever the user configures logs, metrics, tracing, dashboards or alerts, or investigates a problem that crosses modules/services."
---

# Observability

Base: ch. 10 (p. 384-430): difference between monitoring and observability, log aggregation, metrics, distributed tracing, "are we well?" (SLA/SLO/SLI), alerting, semantic monitoring, testing in production, standardization and choosing tools.

## Start with the basics (Newman suggests starting simple)
1. **Aggregated, structured logs** (JSON) in one place, with `traceId`, `spanId`, service, version and business ID when there is one. In recent Spring Boot, structured logging is native (`logging.structured.format.console=ecs` or `logstash`).
2. **Correlation**: the same trace id from the gateway to the last listener. Micrometer Tracing propagates it automatically over HTTP and, with configuration, over messaging; include the id in events.
3. **Metrics** (Micrometer + Prometheus): RED per endpoint (rate, errors, duration), queues, connection pool, JVM; business metrics (`subscriptions_created_total`).
4. **Distributed tracing**: export via OTLP to Tempo/Jaeger/Zipkin. Adjust sampling to the volume.

## Are we well?
- Define SLIs (e.g. % of requests under 300 ms) and SLOs per critical journey.
- Alert on symptoms that affect the user (SLO being consumed), not on every CPU metric. An alert must be actionable and rare; an ignored alert is noise.

## Semantic monitoring
Periodic synthetic transactions that exercise real journeys (create a test user, subscribe a test plan) and alert if they fail. Mark synthetic data so it does not pollute business metrics.

## Standardize
Log format, metric names and trace fields identical across all modules/services. Wrap them in an internal starter (`ms-code-reuse-libs`).

## Output
Configuration (`application.yml`, dependencies), list of proposed metrics/SLOs and alerts with threshold and expected action.
