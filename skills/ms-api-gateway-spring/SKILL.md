---
name: ms-api-gateway-spring
description: "Configura o Spring Cloud Gateway como porta de entrada (norte-sul) com rotas via Eureka, autenticacao na borda, rate limit e CORS, evitando os maus usos descritos por Newman (agregacao, logica de negocio, reescrita de protocolo, trafego leste-oeste). Use sempre que o usuario falar em gateway, rotas, borda, entrada da API, CORS, rate limit ou strangler fig na borda."
---

# API Gateway com Spring Cloud Gateway

Base: cap. 5, "Service Meshes and API Gateways" (p. 207-217). O gateway serve o trafego norte-sul (de fora para dentro): mapear requisicoes externas para servicos, autenticacao, chaves de API, rate limit, logs. Newman alerta contra gateways que fazem demais: agregacao de chamadas com logica condicional, reescrita de protocolo e uso para chamadas internas entre servicos. Agregacao para telas vai para BFF/GraphQL (cap. 14); processo de negocio vai para saga (cap. 6).

## Artefato e propriedades (versoes recentes)
A partir do Spring Cloud 2025.0 os nomes mudaram:
- reativo: `spring-cloud-starter-gateway-server-webflux`, propriedades em `spring.cloud.gateway.server.webflux.*`
- servlet: `spring-cloud-starter-gateway-server-webmvc`, propriedades em `spring.cloud.gateway.server.webmvc.*`
Tutoriais antigos com `spring.cloud.gateway.routes` nao funcionam mais nessas versoes (a propriedade simplesmente nao e aplicada). Confira na documentacao da versao usada.

## Exemplo (webflux + Eureka)
```yaml
spring:
  application.name: gateway
  cloud.gateway.server.webflux:
    routes:
      - id: notificacoes
        uri: lb://notificacoes-service
        predicates: [ Path=/api/notificacoes/** ]
      - id: monolito
        uri: lb://saas-monolito
        predicates: [ Path=/api/** ]       # rota padrao por ultimo (strangler fig)
```
A ordem importa: rotas especificas antes da rota geral do monolito.

## Responsabilidades permitidas
- Roteamento e strangler fig.
- Validacao do token (OAuth2 Resource Server) e propagacao do JWT para baixo (`ms-autenticacao-autorizacao`).
- Rate limit, CORS (so no gateway, para evitar header duplicado), limites de tamanho, IDs de correlacao/trace.

## Proibido no gateway
- Chamar varios servicos e montar resposta com regra de negocio.
- Regras especificas de um servico (o comportamento do gateway deve ser generico).
- Ser caminho obrigatorio para chamadas servico-a-servico.

## Operacao
Gateway e ponto unico de falha: duas ou mais instancias, health checks, timeouts por rota, metricas por rota.
