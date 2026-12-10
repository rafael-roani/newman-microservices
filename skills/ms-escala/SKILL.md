---
name: ms-escala
description: "Escolhe como escalar um modulo/servico pelos quatro eixos de Newman: vertical, duplicacao horizontal, particionamento de dados e decomposicao funcional, comecando pelo mais simples. Use quando o usuario falar em performance, carga, gargalo, escalar, autoscaling, sharding ou 'o sistema vai aguentar?'."
---

# Escala

Base: cap. 13 (p. 520-559): os quatro eixos (vertical, duplicacao horizontal, particionamento de dados, decomposicao funcional), combinacao de modelos, comecar pequeno, cache, autoscaling e "recomecar".

## Ordem recomendada (do mais barato ao mais caro)
| Eixo | Quando | Custo |
| --- | --- | --- |
| Vertical (maquina maior) | Gargalo de CPU/memoria, solucao rapida | Baixo; tem teto |
| Duplicacao horizontal (mais instancias) | Servico sem estado atras de load balancer | Exige estado fora da instancia (sessao, cache local) |
| Particionamento de dados (por tenant, por chave) | Banco e o gargalo | Alto: roteamento, rebalanceamento, consultas cruzadas |
| Decomposicao funcional (extrair servico) | Uma parte tem perfil de carga diferente | Alto: tudo de microsservicos |

## Regras
- Meca antes (`ms-observabilidade`): ache o gargalo real.
- Comece pequeno e com o eixo mais simples que resolve.
- Replicas de leitura para carga de leitura; filas para nivelar picos de escrita.
- Para SaaS multi-tenant: particionar por tenant e um caminho natural quando um banco unico nao aguentar; projete o `tenant_id` em toda tabela desde ja.
- Autoscaling: por metrica de carga (CPU, fila, requisicoes) com limites minimo/maximo; cuidado com o banco, que nao escala junto.
- Se a arquitetura atual nao aguenta 10x, aceite que pode ser preciso redesenhar; nao superdimensione para uma escala que talvez nunca chegue.

## Saida
Gargalo identificado (com evidencia), eixo escolhido, mudancas necessarias e como medir o ganho.
