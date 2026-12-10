---
name: ms-ui-bff
description: "Organiza a camada de interface e sua integracao com servicos: backend for frontend (BFF), gateway agregador central (e por que evitar), GraphQL, micro frontends e decomposicao por pagina/widget. Use sempre que o usuario construir front-end (Next.js, React, mobile) que consome varios modulos/servicos, precisar agregar dados para uma tela, ou falar em BFF/micro frontend."
---

# Interfaces de usuario e BFF

Base: cap. 14 (p. 561-602): modelos de propriedade, monolito de front-end, micro frontends, decomposicao por pagina e por widget, gateway agregador central, BFF e GraphQL.

## Agregacao para telas
- **Evite** o gateway agregador central com regra de cada tela: vira gargalo de mudanca e mistura preocupacoes de clientes diferentes.
- **BFF**: um backend por tipo de experiencia (web, mobile), dono da agregacao e do formato para aquela interface. Mantem o gateway generico.
- **GraphQL**: alternativa quando muitas telas precisam de combinacoes diferentes dos mesmos dados.
- Agregacao que e processo de negocio (com regras e passos) nao e BFF: e saga ou servico de dominio.

## Neste projeto (Spring + front-end separado)
- Fase monolito: o proprio monolito expoe endpoints orientados a tela num pacote `web`/`bff` que chama APIs publicas dos modulos.
- Fase servicos: um servico `bff-web` (Spring) atras do gateway, chamando servicos via Eureka; mobile ganha o seu se o formato divergir.
- O BFF nao guarda estado de dominio nem regra de negocio; so compoe, adapta e cacheia.

## Front-end
- Monolito de front-end e o padrao para time pequeno.
- Micro frontends (por pagina ou widget) so quando times diferentes precisarem publicar partes da UI de forma independente; tem custo de consistencia visual e de desempenho.

## Saida
Para a tela/jornada: chamadas necessarias, onde agregar (BFF/GraphQL/servico), contrato da resposta da tela e tratamento de falha parcial (mostrar o que der).
