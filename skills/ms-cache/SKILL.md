---
name: ms-cache
description: "Projeta cache em Spring (Caffeine, Redis, HTTP caching) para desempenho, escala e robustez: onde cachear (cliente, servidor, requisicao), invalidacao (TTL, eventos), frescor e riscos. Use sempre que o usuario adicionar @Cacheable, Redis, cache HTTP, ou quiser reduzir chamadas/latencia entre servicos."
---

# Cache

Base: cap. 13, "Caching" (p. 539-556): cache para desempenho, escala e robustez; onde cachear; invalidacao (TTL, notificacao, write-through, write-behind); a regra de ouro; frescor x otimizacao; envenenamento de cache.

## Regra de ouro (Newman)
Cache no menor numero de lugares possivel. Cada camada de cache adiciona atraso de frescor e dificulta entender por que um dado esta velho.

## Onde
- **No cliente** (consumidor guarda resposta do servico remoto): reduz chamadas de rede e da robustez se o produtor cair. Spring Cache + Caffeine local, com TTL.
- **No servidor** (produtor guarda resultado caro): invisivel para consumidores; bom para calculos e consultas pesadas.
- **Por requisicao**: memoizar dentro de uma requisicao para evitar repetir a mesma chamada.
- **Compartilhado (Redis)**: quando varias instancias precisam do mesmo cache; cuidado para nao virar acoplamento comum entre servicos (cada servico com seu namespace).

## Invalidacao
- TTL: simples; defina pelo quanto de atraso o negocio tolera (`ms-cap-consistencia`).
- Por evento: listener de `ProdutoAlterado` remove/atualiza a chave; mais fresco, mais complexo.
- HTTP: `Cache-Control`, `ETag`/`If-None-Match` para consumidores HTTP.

## Cuidados
- Nunca cachear dado por usuario/tenant com chave sem usuario/tenant (vazamento entre clientes).
- Envenenamento: um `Cache-Control` errado pode deixar respostas antigas presas em caches que voce nao controla; revise cabecalhos.
- Cache nao substitui consertar consulta lenta.

## Saida
Para cada cache: o que, onde, chave (incluindo tenant), TTL/invalidacao, tamanho maximo e metrica de hit rate.
