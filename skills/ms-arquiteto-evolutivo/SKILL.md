---
name: ms-arquiteto-evolutivo
description: "Aplica a visao de arquiteto evolutivo: metas estrategicas, principios e praticas, padroes minimos obrigatorios (monitoramento, interfaces, seguranca arquitetural), governanca por caminho pavimentado (exemplares e template de servico), divida tecnica e excecoes, registrando decisoes em ADRs. Use quando o usuario definir padroes do projeto, criar template de servico, registrar decisao de arquitetura, ou avaliar divida tecnica."
---

# Arquiteto evolutivo

Base: cap. 16 (p. 643-671): arquitetura como habilitar mudanca, definicao de fronteiras, abordagem por principios (metas estrategicas, principios, praticas), padroes minimos, governanca e caminho pavimentado, divida tecnica e tratamento de excecoes.

## Estrutura de decisao
1. **Metas estrategicas** (do negocio): ex.: "lancar um modulo de nicho novo em semanas", "atender clientes com exigencia de LGPD".
2. **Principios** que derivam das metas: ex.: "modulos de nicho nao alteram modulos genericos", "todo dado pessoal fica no modulo identidade".
3. **Praticas** que implementam os principios: ex.: "pontos de extensao por interface", "teste `ApplicationModules.verify()` no CI".
Mantenha poucos principios (menos de 10) em `docs/arquitetura/principios.md`.

## Padroes minimos (o que todo modulo/servico deve cumprir)
- Monitoramento: logs/metricas/tracing no padrao (`ms-observabilidade`).
- Interfaces: contratos explicitos e evolucao compativel (`ms-evolucao-contratos`).
- Seguranca arquitetural: timeouts/circuit breakers e autenticacao (`ms-resiliencia`, `ms-autenticacao-autorizacao`).
Fora disso, liberdade.

## Caminho pavimentado
- Um **servico exemplar** real seguindo tudo.
- Um **template** (ex.: projeto base Spring com observabilidade, seguranca, Eureka client e testes prontos) para novos servicos/modulos. Facil fazer o certo, sem proibir o resto.

## ADRs
Registre decisoes em `docs/adr/NNNN-titulo.md`: contexto, decisao, alternativas, consequencias. Use o comando `/ms-adr`.

## Divida tecnica e excecoes
Divida e escolha consciente com registro e plano. Quando uma excecao a um principio se repete varias vezes, o principio provavelmente precisa mudar.
