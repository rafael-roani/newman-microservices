---
name: ms-cap-consistencia
description: "Decide entre consistencia e disponibilidade (CAP) por funcionalidade quando ha dados replicados ou distribuidos entre modulos/servicos, e define onde aceitar consistencia eventual. Use quando o usuario perguntar sobre dados desatualizados, replicas, cache, projecoes por evento, 'o dado precisa estar atualizado na hora?', ou leitura apos escrita."
---

# CAP e consistencia

Base: cap. 12, "CAP Theorem" (p. 506-512): sob particao de rede, escolhe-se entre consistencia e disponibilidade; nao e tudo-ou-nada, a escolha pode variar por funcionalidade, e o mundo real ja e eventualmente consistente.

## Como decidir por funcionalidade
Pergunte: "se esse dado estiver alguns segundos desatualizado, o que acontece?"
- Nada grave (catalogo, contadores, dashboards, notificacoes) -> **AP**: aceite consistencia eventual, prefira responder.
- Prejuizo real (saldo, limite de credito, estoque no checkout, permissao revogada) -> **CP** naquele ponto: consulte o dono do dado, ou recuse a operacao se nao puder confirmar.

## Padroes neste projeto
- Projecoes locais por evento sao AP por definicao: mostre "atualizado em" quando importar.
- Escritas sempre no dono do dado (consistente localmente); leituras em outros modulos podem ser eventuais.
- Leitura apos escrita do proprio usuario: leia do dono logo apos a escrita ou devolva o estado novo na resposta.
- Compensacao (saga) e o mecanismo para corrigir decisoes tomadas com dado eventual.

## Saida
Tabela: `funcionalidade | dado | tolerancia a atraso | escolha (AP/CP) | mecanismo`.
