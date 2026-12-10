---
name: ms-acoplamento-coesao
description: "Diagnostica e corrige acoplamento entre modulos/servicos usando a classificacao de Newman (dominio, pass-through, comum, de conteudo) e avalia coesao. Use quando o usuario revisar arquitetura, quando uma mudanca 'vazar' para varios modulos, quando houver tabela/biblioteca compartilhada, objetos repassados entre servicos, ou pedir para 'reduzir acoplamento'."
---

# Acoplamento e coesao

Base: cap. 2, "Coupling", "Cohesion" e "Types of Coupling" (p. 60-77).

## Regra geral
Coesao alta: o que muda junto fica junto. Acoplamento baixo: mudar um modulo raramente obriga a mudar outro. Os quatro tipos abaixo vao do mais aceitavel ao mais perigoso.

## 1. Acoplamento de dominio (aceitavel, minimize)
Um modulo usa funcionalidade de outro (Pedido chama Estoque). Inevitavel. Mitigue: interface pequena, passe so o necessario, prefira eventos quando o chamador nao precisa da resposta.

## 2. Acoplamento pass-through (repasse)
Um modulo recebe dados so para repassar a outro mais adiante. Mudanca no formato final obriga a mudar o intermediario.
Correcoes: chamar o destino direto; ou o intermediario aceitar o dado como blob opaco; ou o intermediario esconder a necessidade do destino (montar o dado ele mesmo).

## 3. Acoplamento comum
Varios modulos leem/escrevem o mesmo dado compartilhado (tabela, cache, arquivo, config). Ninguem e dono; mudar o esquema quebra todos.
Correcoes: eleger um dono do dado; os outros acessam via API ou eventos; transicoes de estado validadas so pelo dono (maquina de estados no dono).

## 4. Acoplamento de conteudo (evitar sempre)
Um modulo altera o estado interno de outro diretamente (ex.: UPDATE na tabela de outro modulo, usar repositorio alheio). Quebra a ocultacao de informacao.
Correcao: trocar por chamada a API do dono, que valida a mudanca.

## Como diagnosticar no codigo Java/Spring
- Imports cruzando `internal` -> conteudo/comum (o teste `ApplicationModules.verify()` pega).
- SQL/JPQL citando tabela de outro schema -> comum ou conteudo.
- DTO que atravessa 3+ modulos inalterado -> pass-through.
- Lib "shared-model" com entidades usadas por todos -> comum (ver `ms-reuso-codigo-libs`).
- Commits que sempre tocam os mesmos 2 modulos juntos -> coesao errada; talvez sejam um modulo so.

## Saida
Tabela: `origem -> destino | tipo | evidencia (arquivo:linha) | correcao proposta | esforco`. Ordene por tipo, do mais perigoso (conteudo) ao menos.
