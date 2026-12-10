---
name: ms-fronteiras-alternativas
description: "Avalia criterios alternativos ao dominio para tracar fronteiras de modulos/servicos: volatilidade, dados (sensibilidade/LGPD), tecnologia e organizacao. Use quando o usuario hesitar entre formas de dividir, quando uma parte muda muito mais que outra, lida com dados sensiveis, ou precisa de tecnologia diferente."
---

# Fronteiras alem do dominio

Base: cap. 2, "Alternatives to Business Domain Boundaries" (p. 89-98) e "Mixing Models and Exceptions" (p. 98).

O dominio de negocio e o criterio padrao. Estes criterios ajustam ou desempatam:

| Criterio | Pergunta | Exemplo neste projeto |
| --- | --- | --- |
| Volatilidade | Essa parte muda muito mais que o resto? | Regras de um modulo de nicho em validacao com clientes |
| Dados | Contem dado sensivel que merece isolamento e auditoria propria? | Dados pessoais/LGPD, credenciais, dados fiscais |
| Tecnologia | Precisa de runtime/banco realmente diferente? | Busca full-text, processamento pesado, ML |
| Organizacao | Outro time/pessoa vai ser dono? | Freelancer cuidando de um modulo |

## Cuidados
- Volatilidade sozinha nao basta: separar so o que muda muito, sem coesao de dominio, cria acoplamento pass-through.
- Dividir por camada tecnica (um servico de "banco", um de "regras") quase sempre e erro.
- E normal misturar criterios: dominio primeiro, depois isolar um pedaco por dados sensiveis.

## Saida
Para cada fronteira candidata: criterio principal, criterios secundarios, risco de acoplamento criado, recomendacao.
