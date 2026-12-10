---
name: ms-ddd-bounded-contexts
description: "Modela o dominio com DDD 'na medida' (linguagem ubiqua, agregados, bounded contexts) e mapeia contextos para modulos/servicos Spring. Use sempre que o usuario definir modulos, entidades principais, nomes de classes de dominio, agregados, ou perguntar 'onde fica essa regra?' ou 'como dividir o dominio?'."
---

# DDD na medida para fronteiras de modulos

Base: cap. 2, "Just Enough Domain-Driven Design" (p. 77-89) e "The Case for DDD for Microservices" (p. 89).

## Linguagem ubiqua
Use no codigo os termos do negocio (em portugues, se o negocio fala portugues): `Assinatura`, `Fatura`, `Cobranca`, nao `Record`, `Item2`. Mesma palavra, mesmo significado dentro do contexto. Se a mesma palavra significa coisas diferentes em areas diferentes, isso e um sinal de dois bounded contexts.

## Agregado
- Unidade de consistencia com ciclo de vida proprio e uma raiz (`Pedido` com `ItensPedido`).
- Pertence a **um** modulo/servico. Fora dele, so referencia por ID.
- Transacao altera um agregado por vez; consistencia entre agregados e eventual (eventos).
- Em JPA: raiz e `@Entity` com repositorio; filhos sem repositorio proprio; referencias a outros agregados como `UUID clienteId`, nunca `@ManyToOne Cliente`.
- Modele as transicoes como metodos (`pedido.confirmar()`), com maquina de estados interna.

## Bounded context
- Fronteira onde um modelo e valido. Esconde modelos internos e expoe um modelo compartilhado minimo.
- O mesmo conceito pode existir em dois contextos com dados diferentes (Cliente em Faturamento x Cliente em Suporte). Nao force um "Cliente" global.

## Mapeamento para este projeto
- Comece com 1 bounded context = 1 modulo Spring Modulith.
- Contextos grandes podem virar varios modulos/servicos depois, mas os agregados nao se dividem entre servicos.
- Modulos genericos (identidade, seguranca, notificacoes) sao contextos de suporte; modulos de nicho sao os contextos centrais (core domain).

## Saida ao modelar
1. Glossario (termo, significado, contexto).
2. Lista de contextos com responsabilidades.
3. Agregados por contexto (raiz, invariantes, estados).
4. Relacoes entre contextos (quem consome o que; sincrono ou evento).
Para descobrir isso com o usuario, use a skill `ms-event-storming`.
