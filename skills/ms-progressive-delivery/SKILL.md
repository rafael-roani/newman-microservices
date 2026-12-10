---
name: ms-progressive-delivery
description: "Separa deploy de release com feature toggles, canary, blue-green e parallel run em Spring. Use sempre que o usuario quiser liberar funcionalidade aos poucos, testar em producao com seguranca, ativar modulo por cliente/tenant, ou reduzir risco de um deploy."
---

# Entrega progressiva

Base: cap. 8, "Progressive Delivery" (p. 341-346): separar deploy de release, feature toggles, canary e parallel run; cap. 3 (p. 111-112) para o uso dessas tecnicas na migracao.

## Separe deploy de release
Codigo pode estar em producao desligado. Ligar e uma decisao de negocio, reversivel sem novo deploy.

## Feature toggles em Spring
- Simples: `@ConditionalOnProperty` para ligar modulos inteiros (exige restart).
- Em tempo de execucao e por tenant: biblioteca de flags (ex.: Togglz, Unleash, OpenFeature) consultada no ponto de decisao.
- Toda flag tem dono e data para remover; flag esquecida vira divida tecnica.

## Canary
Mande uma fracao do trafego para a versao nova (pesos por rota no Spring Cloud Gateway com o predicado `Weight`, ou pelo orquestrador) e compare erros/latencia antes de aumentar. Defina antes o criterio de rollback.

## Parallel run
Execute implementacao antiga e nova com a mesma entrada, sirva a antiga e compare resultados (log/metrica de divergencia). Ideal para regras criticas (calculo fiscal, cobranca) e para validar um modulo extraido.

## Saida
Plano de release: flag/peso, etapas (1% -> 10% -> 50% -> 100%), metricas observadas em cada etapa, criterio de avanco e de rollback.
