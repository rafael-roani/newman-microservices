---
name: ms-information-hiding
description: "Aplica ocultacao de informacao (information hiding) ao desenhar a API publica de um modulo ou servico: o que expor, o que esconder, DTOs x entidades, contratos estaveis. Use sempre que o usuario criar endpoints, interfaces publicas de modulo, DTOs, eventos, ou perguntar 'devo expor isso?'."
---

# Ocultacao de informacao

Base: cap. 2, "Information Hiding" (p. 58-60) e cap. 5, "Hide Internal Implementation Detail" (p. 160).

## Ideia
Uma fronteira boa esconde o maximo e expoe o minimo. Tudo que fica escondido pode mudar sem coordenar com ninguem; tudo que e exposto vira contrato. Quanto menor o contrato, mais barato evoluir e mais facil extrair o modulo depois.

## Checklist ao desenhar a API publica
1. Comece fechado: tudo em `internal`, e so promova o que um consumidor real precisa hoje.
2. Exponha comportamento (`aprovarPedido(id)`) em vez de dados crus (`setStatus`).
3. Nunca exponha entidade JPA, `Repository`, `Page<Entity>` ou enums internos de estado. Use `record` DTOs feitos para o consumidor.
4. Nao vaze o modelo de banco: nomes de colunas, IDs sequenciais internos se houver alternativa, flags tecnicas.
5. Prefira IDs opacos (UUID) nas fronteiras.
6. Um campo a mais no contrato e barato de adicionar e caro de remover; na duvida, deixe fora.
7. Documente o contrato (OpenAPI para HTTP, AsyncAPI ou classes de evento versionadas).

## Sinais de vazamento
- Consumidor precisa entender regra interna para usar a API.
- Mudanca interna exigiu mudar outro modulo.
- DTO publico espelha a entidade campo a campo.

## Saida esperada
Ao propor uma API, liste: operacoes expostas, DTOs (com campos), eventos publicados, e o que deliberadamente ficou escondido.
