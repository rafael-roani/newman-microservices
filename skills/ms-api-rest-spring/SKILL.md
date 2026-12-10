---
name: ms-api-rest-spring
description: "Desenha e implementa APIs HTTP/REST entre servicos e para clientes com Spring Boot seguindo os principios de Newman: interface explicita, agnostica de tecnologia, simples para o consumidor, sem vazar implementacao. Use sempre que o usuario criar controller, endpoint, cliente HTTP (RestClient/Feign), definir payloads ou erros de API."
---

# APIs REST com Spring

Base: cap. 5, "Looking for the Ideal Technology" (p. 158-160) e "REST" (p. 165-172); comparacao com RPC (p. 161) e GraphQL (p. 172).

## Principios
1. Facilite compatibilidade retroativa (adicionar sem quebrar).
2. Interface explicita: contrato OpenAPI gerado ou escrito, publicado junto ao servico.
3. Agnostica de tecnologia: nada de tipos Java/serializacao Java no contrato; JSON com tipos simples.
4. Simples para o consumidor: recursos com nomes do dominio, erros previsiveis.
5. Esconde a implementacao: DTOs proprios, nunca entidades.

## Padrao de implementacao
- Controllers finos; regra no servico de aplicacao do modulo.
- DTOs de entrada/saida como `record` com Bean Validation.
- Erros com `ProblemDetail` (RFC 9457) via `@RestControllerAdvice`; codigos de erro de negocio estaveis em um campo proprio.
- Paginacao explicita; nunca retornar `Page<Entity>`.
- Versao no caminho (`/v1/`) so quando houver quebra inevitavel; ver `ms-evolucao-contratos`.
- Operacoes que criam recursos aceitam `Idempotency-Key` (`ms-idempotencia`).

## Clientes entre servicos
```java
@Bean @LoadBalanced RestClient.Builder lbRestClientBuilder() { return RestClient.builder(); }

@Bean RestClient faturamentoClient(@LoadBalanced RestClient.Builder b) {
    return b.baseUrl("http://faturamento-service").build();   // nome registrado no Eureka
}
```
Sempre com timeouts configurados e Resilience4j em volta (`ms-resiliencia`). OpenFeign tambem serve; mantenha o cliente em pacote `internal` do consumidor e traduza para o modelo local (anticorrupcao).

## Quando nao usar REST
Chamadas internas de altissimo volume com contrato forte podem usar gRPC; agregacao para telas usa BFF ou GraphQL (`ms-ui-bff`), nao o gateway.
