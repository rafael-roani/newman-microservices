---
name: ms-decidir-microsservicos
description: "Decide se uma funcionalidade, modulo ou o sistema inteiro deve virar microsservico, continuar no monolito modular ou esperar. Use SEMPRE que o usuario perguntar 'devo separar isso em um servico?', 'vale microsservico?', 'quando extrair?', ao planejar arquitetura nova, ou antes de criar qualquer novo deployable, mesmo que ele nao use a palavra microsservico."
---

# Decidir: microsservico, modulo ou esperar

Baseado em *Building Microservices* (2a ed.), cap. 1, "Should I Use Microservices?" (p. 52-55) e cap. 3, "Have a Goal" (p. 101).

## Principio
Microsservicos nao sao objetivo, sao um meio. Comprar a complexidade de um sistema distribuido so se paga quando existe um problema concreto que o monolito modular nao resolve. O padrao deste projeto e **monolito modular primeiro** (Spring Modulith) e extracao incremental quando houver motivo.

## Passo 1 - Exija um objetivo explicito
Pergunte (ou procure no pedido) qual resultado a separacao deve trazer. Motivos validos:
- deploy independente de uma parte que muda muito mais que o resto;
- escala diferente (ex.: o modulo de nicho X recebe 20x mais carga);
- isolamento de falha ou de dados sensiveis (seguranca, LGPD);
- tecnologia diferente realmente necessaria;
- outro time vai assumir aquela parte.
Se nao houver objetivo mensuravel, a resposta padrao e **nao extrair**.

## Passo 2 - Pese os custos (cap. 1, "Microservice Pain Points", p. 46-52)
Para cada candidato, avalie: experiencia de desenvolvimento local, custo de infra, relatorios que cruzam dados, monitoramento, seguranca entre servicos, testes de ponta a ponta, latencia de rede e consistencia de dados. Liste quais desses vao piorar.

## Passo 3 - Sinais de que ainda nao e hora
- dominio ainda instavel (startup, produto sem tracao): fronteiras vao mudar e mover fronteira entre servicos custa caro;
- time de 1-3 pessoas;
- sem CI/CD, sem logs centralizados, sem tracing;
- o modulo ainda le tabelas de outros modulos.

## Passo 4 - Saida
Responda com:
1. Recomendacao: `manter no monolito` | `isolar melhor como modulo` | `extrair agora` | `preparar para extrair depois`.
2. Objetivo que justifica (ou a falta dele).
3. Custos que entram.
4. Pre-requisitos faltando (ver skill `ms-checklist-servico`).
5. Proximo passo concreto (ex.: usar `ms-extrair-modulo`).

## Regra deste projeto
Eureka e Spring Cloud Gateway so entram quando existir o **segundo deployable**. Enquanto tudo for um processo, a comunicacao entre modulos e por API publica do modulo e eventos de aplicacao, nao por HTTP.
