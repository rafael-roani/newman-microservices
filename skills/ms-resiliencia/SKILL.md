---
name: ms-resiliencia
description: "Aplica padroes de estabilidade com Resilience4j/Spring: timeouts, retries com backoff, bulkheads, circuit breakers, isolamento, redundancia e degradacao graciosa de funcionalidade. Use sempre que houver chamada remota (HTTP, banco, broker, API de terceiros), quando o usuario falar em falhas em cascata, lentidao, indisponibilidade, fallback ou resiliencia."
---

# Resiliencia

Base: cap. 12 (p. 481-505): o que e resiliencia (robustez, recuperacao, extensibilidade graciosa, adaptabilidade), falha esta em todo lugar, quanto e demais, degradar funcionalidade e padroes de estabilidade.

## Primeiro: decida o que degradar
Para cada dependencia, responda: se ela cair, a funcionalidade para, degrada ou ignora? Ex.: recomendacoes fora -> mostrar lista padrao; notificacao fora -> enfileirar e seguir; pagamento fora -> falhar com mensagem clara. Isso e decisao de negocio; pergunte ao usuario.

## Padroes (todos obrigatorios em chamada remota)
- **Timeout** em toda chamada: conexao e leitura, configurados explicitamente (RestClient com `JdkClientHttpRequestFactory`/`HttpClient` com timeouts; JDBC/Hikari com `connectionTimeout`). Sem timeout, uma dependencia lenta derruba o chamador.
- **Retry** so para falhas transitorias e operacoes idempotentes, com poucas tentativas, backoff exponencial e jitter. Some retries + timeouts e confira se cabe no tempo que o usuario espera.
- **Circuit breaker**: abre apos taxa de falhas, falha rapido, testa de novo (half-open). Fallback coerente com a decisao de degradacao.
- **Bulkhead**: limite de concorrencia/pool separado por dependencia, para uma lenta nao esgotar threads de todas.
- **Isolamento e redundancia**: varias instancias, em zonas diferentes quando possivel; fila entre produtor e consumidor absorve picos.
- **Idempotencia** para tornar retries seguros (`ms-idempotencia`).

## Resilience4j (Spring Boot)
```java
@CircuitBreaker(name = "faturamento", fallbackMethod = "faturaIndisponivel")
@Retry(name = "faturamento")
@Bulkhead(name = "faturamento")
@TimeLimiter(name = "faturamento") // para chamadas assincronas
public FaturaDto buscar(UUID id) { ... }
```
Configure por instancia em `resilience4j.*` no `application.yml` e exporte metricas pelo Actuator/Micrometer.

## Saida
Tabela por dependencia: `dependencia | timeout | retry | circuit breaker | bulkhead | fallback/degradacao | metrica/alerta`.
