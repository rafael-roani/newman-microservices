---
description: "Avalia se um modulo deve virar microsservico e, se sim, gera o plano de extracao"
argument-hint: "<modulo>"
---

Avalie o modulo `$ARGUMENTS`.
1. Aplique `ms-decidir-microsservicos` com evidencias do codigo e pergunte o objetivo de negocio, se nao estiver no contexto.
2. Se a recomendacao for extrair, use o agente `ms-planejador-extracao` para escrever `docs/extracoes/$ARGUMENTS.md`.
3. Se nao for, liste o que melhorar no modulo para deixa-lo pronto para uma extracao futura.
