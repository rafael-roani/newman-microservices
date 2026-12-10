---
name: ms-chaos-engineering
description: "Planeja game days e experimentos de caos controlados para validar resiliencia de servicos Spring, e conduz postmortems sem culpa. Use quando o usuario quiser testar o que acontece se um servico/banco/broker cair, preparar o sistema para producao, ou analisar um incidente."
---

# Chaos engineering e cultura sem culpa

Base: cap. 12, "Chaos Engineering" (game days, experimentos em producao) e "Blame" (p. 513-517).

## Game day (comece aqui, fora de producao)
1. Hipotese: "se o servico de notificacoes cair, assinaturas continuam sendo criadas e as notificacoes sao enviadas quando ele voltar".
2. Experimento: parar o container/injetar latencia (Toxiproxy, `docker pause`, Chaos Monkey for Spring Boot em staging).
3. Observe metricas, alertas e logs: o alerta disparou? o fallback funcionou? o circuit breaker abriu?
4. Registre aprendizado e correcoes.

## Producao (so com maturidade)
Experimentos pequenos, com raio de dano limitado, botao de parada e horario combinado.

## Postmortem sem culpa
Pergunte "como o sistema permitiu isso?", nao "quem errou?". Estrutura: linha do tempo, impacto, causas contribuintes, o que funcionou, acoes (com dono e prazo). Culpar pessoas faz as pessoas esconderem informacao, e informacao e o que previne o proximo incidente.
