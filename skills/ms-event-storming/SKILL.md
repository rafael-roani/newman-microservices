---
name: ms-event-storming
description: "Conduz uma sessao de Event Storming guiada (por texto) para descobrir eventos de dominio, comandos, agregados e bounded contexts de uma funcionalidade ou produto. Use quando o usuario estiver comecando um modulo de nicho, nao souber como dividir o dominio, ou pedir para 'mapear o fluxo de negocio'."
---

# Event Storming guiado

Base: cap. 2, "Event Storming" (p. 86-88).

## Como conduzir (em texto, com o usuario)
1. **Eventos de dominio**: peca ao usuario (ou extraia da descricao) os fatos relevantes no passado: `AssinaturaCriada`, `PagamentoRecusado`. Liste em ordem temporal. Nao discuta tecnologia.
2. **Comandos**: para cada evento, o que o causou (`CriarAssinatura`) e quem dispara (usuario, sistema, agendamento, outro evento).
3. **Agregados**: agrupe comandos/eventos pela entidade que garante as regras (`Assinatura`).
4. **Politicas**: "quando X acontecer, faca Y" (`Quando PagamentoRecusado -> NotificarCliente`). Viram listeners.
5. **Bounded contexts**: circule grupos de agregados com linguagem e donos comuns.
6. **Pontos quentes**: marque duvidas, regras desconhecidas, conflitos de termo.

## Formato de saida
```
## Linha do tempo
1. [Comando] CriarAssinatura (usuario) -> [Agregado] Assinatura -> [Evento] AssinaturaCriada
2. [Politica] Quando AssinaturaCriada -> GerarPrimeiraCobranca (modulo Faturamento)
...
## Contextos propostos
- Assinaturas: Assinatura, Plano
- Faturamento: Cobranca, Fatura
## Pontos em aberto
- ...
```
Depois, converta: contextos -> modulos (`ms-monolito-modular-spring`), politicas -> `@ApplicationModuleListener`, eventos que cruzam contextos -> eventos publicos versionados (`ms-eventos-dominio`).

Nao invente regras de negocio: o que o usuario nao informou vira ponto em aberto.
