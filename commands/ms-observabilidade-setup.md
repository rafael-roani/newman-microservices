---
description: "Configura logs estruturados, metricas, tracing e alertas basicos no monolito ou servico"
argument-hint: "[modulo ou servico]"
---

Configure observabilidade em `$ARGUMENTS` (ou no projeto todo) seguindo `ms-observabilidade`:
logging estruturado com traceId, Micrometer + Prometheus, Micrometer Tracing com exportacao OTLP, metricas de negocio dos modulos, e um rascunho de SLOs e alertas para as jornadas criticas. Se a stack de coleta (Grafana/Tempo/Loki/Prometheus) nao existir, adicione-a ao `docker-compose.yml` para uso local.
