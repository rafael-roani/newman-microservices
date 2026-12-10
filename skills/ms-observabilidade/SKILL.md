---
name: ms-observabilidade
description: "Implementa observabilidade em Spring Boot: logs estruturados agregados com correlacao, metricas Micrometer, tracing distribuido (Micrometer Tracing/OpenTelemetry), SLOs, alertas e monitoramento semantico. Use sempre que o usuario configurar logs, metricas, tracing, dashboards, alertas, ou investigar problema que atravessa modulos/servicos."
---

# Observabilidade

Base: cap. 10 (p. 384-430): diferenca entre monitoramento e observabilidade, agregacao de logs, metricas, tracing distribuido, "estamos bem?" (SLA/SLO/SLI), alertas, monitoramento semantico, testes em producao, padronizacao e escolha de ferramentas.

## Comece pelo basico (Newman sugere comecar simples)
1. **Logs agregados e estruturados** (JSON) em um so lugar, com `traceId`, `spanId`, servico, versao e ID de negocio quando houver. No Spring Boot recente, logging estruturado e nativo (`logging.structured.format.console=ecs` ou `logstash`).
2. **Correlacao**: o mesmo trace id do gateway ate o ultimo listener. Micrometer Tracing propaga automaticamente em HTTP e, com configuracao, em mensageria; inclua o id nos eventos.
3. **Metricas** (Micrometer + Prometheus): RED por endpoint (taxa, erros, duracao), filas, pool de conexoes, JVM; metricas de negocio (`assinaturas_criadas_total`).
4. **Tracing distribuido**: exportar via OTLP para Tempo/Jaeger/Zipkin. Amostragem ajustada ao volume.

## Estamos bem?
- Defina SLIs (ex.: % de requisicoes < 300 ms) e SLOs por jornada critica.
- Alerte sobre sintomas que afetam o usuario (SLO sendo consumido), nao sobre cada metrica de CPU. Alerta deve ser acionavel e raro; alerta ignorado e ruido.

## Monitoramento semantico
Transacoes sinteticas periodicas que exercitam jornadas reais (criar usuario de teste, assinar plano de teste) e alertam se falharem. Marque dados sinteticos para nao poluir metricas de negocio.

## Padronize
Formato de log, nomes de metricas e campos de trace iguais em todos os modulos/servicos. Encapsule num starter interno (`ms-reuso-codigo-libs`).

## Saida
Configuracao (`application.yml`, dependencias), lista de metricas/SLOs propostos e alertas com limiar e acao esperada.
