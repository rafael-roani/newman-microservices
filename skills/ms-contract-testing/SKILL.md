---
name: ms-contract-testing
description: "Implementa testes de contrato dirigidos pelo consumidor (CDC) entre servicos Spring com Spring Cloud Contract ou Pact, inclusive para mensagens. Use sempre que dois servicos se integrarem, quando o usuario quiser substituir testes E2E, garantir que uma mudanca de API nao quebra consumidores, ou falar em Pact/contratos."
---

# Testes de contrato (CDC)

Base: cap. 9, "Contract Tests and Consumer-Driven Contracts (CDCs)" (p. 369-373). Newman cita Pact (multi-linguagem, com broker para versoes) e Spring Cloud Contract (adequado em ecossistema somente JVM).

## Ideia
O consumidor declara o que espera do produtor; o produtor roda essas expectativas no proprio CI. Quebrou o contrato de alguem -> o build do produtor falha antes do deploy, sem precisar subir os dois juntos.

## Qual ferramenta
- Tudo em Java/Spring: **Spring Cloud Contract** e direto (contratos em Groovy/YAML no produtor, stubs publicados para o consumidor via Stub Runner).
- Front-end ou outra linguagem consumindo a API: **Pact** + Pact Broker (com `can-i-deploy` no pipeline).

## Fluxo com Spring Cloud Contract
1. Consumidor e produtor combinam o contrato (PR no repositorio do produtor).
2. Produtor: plugin gera testes a partir do contrato; uma classe base configura o contexto com dados de exemplo.
3. Produtor publica o jar de stubs.
4. Consumidor testa seu cliente HTTP contra o stub (`@AutoConfigureStubRunner`).
5. Mensageria: contratos de mensagem validam o evento publicado (topico/fila e payload).

## Regras
- Contrato cobre o que o consumidor usa, nao o payload inteiro (tolerant reader).
- Contrato quebrado nao se "atualiza para passar" sem falar com o consumidor (`ms-evolucao-contratos`).

## Saida
Contratos (arquivos), classe base do produtor, teste do consumidor com stub, e passo no pipeline.
