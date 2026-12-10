---
name: ms-estrategia-testes
description: "Define a estrategia de testes para monolito modular e microsservicos: testes de unidade, de modulo/servico com Testcontainers e WireMock, poucos testes ponta a ponta, testes em producao e testes nao funcionais. Use sempre que o usuario escrever testes, perguntar como testar integracao entre modulos/servicos, montar suite E2E, ou quando a suite estiver lenta/instavel."
---

# Estrategia de testes

Base: cap. 9 (p. 349-383): escopo de testes (unidade, servico, ponta a ponta), stubs x mocks, problemas dos testes E2E (instaveis, lentos, "metaversao", falta de testabilidade independente), contratos, experiencia do desenvolvedor, testes em producao e testes multifuncionais.

## Piramide deste projeto
1. **Unidade** (muitos, milissegundos): regras de dominio, agregados, politicas. Sem Spring.
2. **Modulo/servico** (alguns por modulo): `@ApplicationModuleTest` no monolito; `@SpringBootTest` + Testcontainers (Postgres, Kafka/RabbitMQ) no servico; dependencias externas com **stubs** (WireMock) em vez de mocks com verificacao rigida.
3. **Contrato** entre consumidor e produtor (`ms-contract-testing`): substitui a maior parte do E2E.
4. **Ponta a ponta** (pouquissimos): so jornadas criticas, por exemplo cadastro -> assinatura -> cobranca.

## Regras para E2E
- Teste instavel e removido ou corrigido na hora; nunca "rodar de novo ate passar".
- Um conjunto pequeno, com dono definido.
- Nao exigir versoes "testadas juntas" de todos os servicos para liberar deploy (anula o deploy independente).

## Em producao
- Smoke tests apos deploy; transacoes sinteticas (`ms-observabilidade`, monitoramento semantico).
- Prefira reduzir tempo de recuperacao (MTTR) a tentar zerar falhas com mais testes pre-producao.

## Multifuncionais
- Desempenho: Gatling/k6 em fluxo critico, com meta de latencia definida.
- Robustez: derrubar dependencia em teste e verificar degradacao (Testcontainers + Toxiproxy).

## Saida
Para a funcionalidade em questao: lista de testes por nivel, ferramentas, o que e stubado e o que roda de verdade.
