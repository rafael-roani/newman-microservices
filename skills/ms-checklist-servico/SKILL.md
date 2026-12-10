---
name: ms-checklist-servico
description: "Checklist de prontidao para criar um novo modulo ou colocar um servico extraido em producao, cobrindo todos os temas do livro (fronteira, dados, contratos, comunicacao, testes, build, deploy, observabilidade, seguranca, resiliencia, dono). Use antes de criar modulo/servico novo, antes do primeiro deploy de um servico, ou quando o usuario pedir 'revisa se esta pronto para producao'."
---

# Checklist de prontidao (modulo ou servico)

Base: Posfacio, "Bringing It All Together" (p. 673-686), que retoma os temas do livro; cada item aponta para a skill correspondente.

## Fronteira e dominio
- [ ] Objetivo claro para existir separado (`ms-decidir-microsservicos`)
- [ ] Linguagem e agregados definidos (`ms-ddd-bounded-contexts`)
- [ ] API publica minima; nada de `internal` exposto (`ms-information-hiding`)
- [ ] Sem acoplamento de conteudo/comum (`ms-acoplamento-coesao`)

## Dados
- [ ] Schema proprio, migracoes proprias, sem joins/FKs cruzadas (`ms-decompor-dados`)
- [ ] Processos multi-modulo modelados como saga (`ms-sagas`)

## Comunicacao e contratos
- [ ] Estilo escolhido por interacao (`ms-estilos-comunicacao`)
- [ ] OpenAPI/eventos documentados e versionados (`ms-schemas-documentacao`)
- [ ] Consumidores idempotentes (`ms-idempotencia`)
- [ ] Testes de contrato com consumidores (`ms-contract-testing`)

## Entrega
- [ ] Pipeline proprio, artefato unico promovido (`ms-build-pipeline`)
- [ ] Container, healthchecks, graceful shutdown, migracoes retrocompativeis (`ms-deploy-containers`)
- [ ] Release com toggle/canary quando arriscado (`ms-progressive-delivery`)
- [ ] Registro no Eureka e rota no gateway, se for servico (`ms-service-discovery-eureka`, `ms-api-gateway-spring`)

## Operacao
- [ ] Logs estruturados, metricas, tracing, SLO e alertas (`ms-observabilidade`)
- [ ] Timeouts, retries, circuit breaker, degradacao definida (`ms-resiliencia`)
- [ ] Autenticacao/autorizacao e segredos fora do codigo (`ms-autenticacao-autorizacao`, `ms-seguranca`)
- [ ] Dono definido e documentado (`ms-ownership-conway`)

## Como usar
Percorra o checklist sobre o codigo real (nao sobre suposicoes); para cada item, marque OK, faltando ou nao se aplica, com evidencia (arquivo) e acao para os faltantes.
