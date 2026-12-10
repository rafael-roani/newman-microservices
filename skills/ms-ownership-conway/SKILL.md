---
name: ms-ownership-conway
description: "Alinha arquitetura e organizacao: Lei de Conway, times alinhados a fluxo, propriedade forte x coletiva, plataforma interna, servicos compartilhados e codigo aberto interno. Use quando o usuario for dividir trabalho entre pessoas/times/freelancers, definir dono de modulo, ou perceber que um modulo virou gargalo de pedidos de mudanca."
---

# Propriedade e Lei de Conway

Base: cap. 15 (p. 603-641): organizacoes fracamente acopladas, Lei de Conway, tamanho de time, autonomia, propriedade forte x coletiva, times habilitadores e plataforma, servicos compartilhados, codigo aberto interno, servico orfao e Conway reverso.

## Aplicacao pratica
- A arquitetura tende a copiar a estrutura de comunicacao de quem a constroi. Desenhe modulos para que cada pessoa/time mexa principalmente nos seus.
- Todo modulo/servico tem um **dono** registrado (`docs/servicos.md`, `CODEOWNERS`). Servico sem dono vira orfao e apodrece.
- Propriedade forte (so o dono altera) para modulos centrais; propriedade coletiva funciona em time pequeno que conversa o tempo todo.
- Contribuicao externa no modelo de codigo aberto interno: outros mandam PR, o dono revisa e decide.
- Muitos pedidos de mudanca chegando a um modulo de varias origens = sinal de responsabilidade mal dividida ou dono errado.
- Plataforma interna (pipeline, observabilidade, templates) reduz carga cognitiva de quem desenvolve funcionalidades.

## Para um time pequeno ou dev solo
Use os mesmos limites mesmo sendo uma pessoa: eles permitem delegar um modulo inteiro (com contrato claro) a outra pessoa ou freelancer no futuro.
