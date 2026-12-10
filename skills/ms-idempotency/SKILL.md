---
name: ms-idempotency
description: "Makes endpoints, commands and event consumers idempotent (Idempotency-Key, deduplication by eventId, naturally idempotent operations) to allow safe retries. Use whenever there is a retry, a queue/topic consumer, a webhook, payment, resource creation via API, or a saga step."
---

# Idempotency

Base: ch. 12, "Idempotency" (p. 504): idempotent operations can be repeated without additional effect, which makes retries and message redeliveries safe.

## Where it is mandatory in this project
- Every event/message consumer (at-least-once delivery).
- Every saga step.
- POSTs that create resources or move money, when the client may repeat them.
- Webhooks received from third parties.

## Techniques
1. **Naturally idempotent operation**: "set status = CANCELLED" instead of "toggle status"; "add points for order X by recording the order", not "add 10 points".
2. **Deduplication by message ID** in the consumer:
   ```java
   @ApplicationModuleListener
   void on(PaymentConfirmed e) {
       if (!processed.registerIfNew(e.eventId(), "billing")) return; // unique (event_id, consumer)
       ...
   }
   ```
   Record and process in the same transaction.
3. **Idempotency-Key in HTTP**: the client sends the header; the server stores (key, body hash, response) for a while; a repeat returns the same response; the same key with a different body -> 422.
4. **Unique constraints in the database** as the last line of defense (e.g. unique on `(order_id)` in the charge table).

## Retries
Only retry idempotent operations. Retrying without idempotency duplicates effects (double charge). Configure retries with a limit and backoff (`ms-resilience`).
