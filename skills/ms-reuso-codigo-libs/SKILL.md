---
name: ms-reuso-codigo-libs
description: "Decide o que pode ser compartilhado entre modulos/servicos como biblioteca e o que deve ser duplicado, evitando o acoplamento causado por DRY excessivo. Use sempre que o usuario quiser criar modulo 'common'/'shared'/'core', lib compartilhada, copiar classe entre servicos, ou compartilhar DTOs/entidades."
---

# Reuso de codigo e bibliotecas compartilhadas

Base: cap. 5, "DRY and the Perils of Code Reuse in a Microservice World" (p. 198-201).

## Regra
DRY dentro de um modulo/servico, sim. Entre servicos, compartilhar codigo cria acoplamento: mudar a lib pode exigir atualizar e reimplantar todos ao mesmo tempo, e uma mudanca na lib nao chega a todos no mesmo instante (cada um atualiza no seu ritmo).

## Pode virar lib compartilhada
- Infraestrutura tecnica sem regra de negocio: configuracao de logging/tracing, formato padrao de erro, utilitarios de seguranca, starters internos (`seu-saas-starter-observabilidade`).
- Clientes gerados a partir de contrato (gerados, nao escritos a mao com regra).

## Nao deve virar lib compartilhada
- Entidades de dominio, regras de negocio, "modelo canonico" de Cliente/Pedido.
- DTOs de um servico usados como modelo interno de outro.

## Se compartilhar
- Versione semanticamente e publique como artefato; cada servico escolhe quando atualizar.
- Nunca dependa de todos atualizarem juntos.
- Lib pequena e focada; uma lib "commons" que cresce sem dono e um alerta.

## No monolito modular
Codigo tecnico comum pode ficar num modulo `shared` (Spring Modulith permite modulos compartilhados). Mantenha-o tecnico; regra de negocio ali e acoplamento comum disfarcado.
