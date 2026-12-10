---
name: ms-idempotencia
description: "Torna endpoints, comandos e consumidores de eventos idempotentes (Idempotency-Key, deduplicacao por eventId, operacoes naturalmente idempotentes) para permitir retentativas seguras. Use sempre que houver retry, consumidor de fila/topico, webhook, pagamento, criacao de recurso via API, ou passo de saga."
---

# Idempotencia

Base: cap. 12, "Idempotency" (p. 504): operacoes idempotentes podem ser repetidas sem efeito adicional, o que torna retentativas e reentregas de mensagens seguras.

## Onde e obrigatorio neste projeto
- Todo consumidor de evento/mensagem (entrega "pelo menos uma vez").
- Todo passo de saga.
- POSTs que criam recursos ou movem dinheiro, quando o cliente pode repetir.
- Webhooks recebidos de terceiros.

## Tecnicas
1. **Operacao naturalmente idempotente**: "definir status = CANCELADA" em vez de "alternar status"; "adicionar pontos do pedido X" registrando o pedido, nao "somar 10 pontos".
2. **Deduplicacao por ID de mensagem** no consumidor:
   ```java
   @ApplicationModuleListener
   void on(PagamentoConfirmado e) {
       if (!processadas.registrarSeNovo(e.eventId(), "faturamento")) return; // unique (event_id, consumidor)
       ...
   }
   ```
   Registrar e processar na mesma transacao.
3. **Idempotency-Key em HTTP**: cliente envia header; servidor guarda (chave, hash do corpo, resposta) por um tempo; repeticao devolve a mesma resposta; mesma chave com corpo diferente -> 422.
4. **Restricoes unicas no banco** como ultima linha de defesa (ex.: unique em `(pedido_id)` na tabela de cobranca).

## Retentativas
So repita operacoes idempotentes. Retentativa sem idempotencia duplica efeitos (cobranca dupla). Configure retries com limite e backoff (`ms-resiliencia`).
