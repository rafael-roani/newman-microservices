---
name: ms-sagas
description: "Modela e implementa sagas (orquestradas ou coreografadas) para processos de negocio que atravessam modulos/servicos, com compensacoes e tratamento de falhas, em vez de transacoes distribuidas. Use sempre que uma operacao precisar alterar dados de mais de um modulo/servico, quando o usuario falar em transacao distribuida, 2PC, rollback entre servicos, fluxo de pedido/pagamento/assinatura, ou compensacao."
---

# Sagas

Base: cap. 6, "Workflow" (p. 223-248): limites das transacoes ACID ao separar dados, por que evitar two-phase commit, sagas, modos de falha (recuperacao para frente e para tras), compensacao, orquestracao x coreografia.

## Regra
Nao use 2PC/XA entre servicos. Um processo que atravessa dominios e uma **saga**: sequencia de transacoes locais, cada uma em um unico modulo/servico, com acoes de compensacao para desfazer semanticamente o que ja foi feito.

## Desenhe antes de codar
1. Liste os passos, o dono de cada um e a transacao local.
2. Para cada passo: compensacao (ex.: `ReservarEstoque` -> `LiberarEstoque`). Compensacao e acao de negocio nova, nao rollback; pode ser imperfeita (e-mail ja enviado nao volta, envia-se outro).
3. Coloque os passos com maior chance de falha **o mais cedo possivel**, e os irreversiveis (cobrar, enviar) o mais tarde possivel.
4. Decida por passo: recuperacao para tras (compensar) ou para frente (tentar de novo ate dar certo).
5. Defina o estado da saga visivel ao usuario (`PENDENTE`, `CONFIRMADA`, `CANCELADA`).

## Orquestrada x coreografada
| | Orquestrada | Coreografada |
| --- | --- | --- |
| Como | Um orquestrador manda comandos e acompanha o estado | Cada participante reage a eventos e publica os seus |
| Vantagem | Fluxo explicito, facil de entender e monitorar | Menor acoplamento, sem ponto central |
| Risco | Orquestrador vira "deus" com logica dos outros | Fluxo implicito, dificil de saber o estado |
| Use quando | Fluxo com muitos passos, um dono claro | Poucos passos, times/modulos independentes |
Para coreografia, gere um ID de correlacao e projete o estado da saga a partir dos eventos para conseguir responder "onde parou?".

## Em Spring (este projeto)
- Orquestrador = servico de aplicacao no modulo dono do processo, com entidade `SagaXxx` persistida (estado + passo atual), avancando por `@ApplicationModuleListener` de respostas/eventos.
- Coreografia = listeners em cada modulo reagindo a eventos publicos.
- Cada passo idempotente (`ms-idempotencia`); timeouts para passos que nao respondem, com job que retoma ou compensa sagas paradas.
- Tracing com o mesmo trace/correlation id do inicio ao fim.

## Saida
Tabela de passos: `passo | dono | transacao local | evento/comando | compensacao | recuperacao (frente/tras)` + diagrama de estados da saga.
