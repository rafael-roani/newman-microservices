---
name: ms-evolucao-contratos
description: "Evolui contratos de APIs e eventos sem quebrar consumidores: mudancas de expansao, tolerant reader, deteccao de quebras no CI, coexistencia de versoes, emular a interface antiga e rastrear uso. Use sempre que o usuario for alterar/remover campo, renomear endpoint, mudar evento, versionar API, ou perguntar se uma mudanca quebra alguem."
---

# Evoluir contratos sem quebrar ninguem

Base: cap. 5, "Handling Change Between Microservices", "Avoiding Breaking Changes" e "Managing Breaking Changes" (p. 185-198); "Structural Versus Semantic Contract Breakages" (p. 183).

## Primeiro: evite a quebra
- **Expansao**: adicione campos/endpoints novos; nao remova nem mude significado.
- **Tolerant reader** no consumidor: leia so o que usa, ignore desconhecidos (`spring.jackson.deserialization.fail-on-unknown-properties=false`, ja padrao no Boot), nao valide o payload inteiro.
- **Interface explicita** (OpenAPI/AsyncAPI/classes de evento) para comparar versoes.
- **Detecte cedo**: compare o contrato novo com o publicado no CI (ex.: openapi-diff) e rode testes de contrato (`ms-contract-testing`).
- Lembre que existe quebra **semantica** (mesmo formato, significado diferente, ex.: valor passa a ser em centavos). Ferramenta nao pega; revisao pega.

## Se a quebra for inevitavel
1. **Emular a interface antiga** (preferencia, segundo Newman): o mesmo servico expoe `/v1` e `/v2`; v1 adapta para a logica nova. Um deploy, um codigo.
2. **Coexistir versoes do servico** (duas instancias v1 e v2): evite; correcoes precisam ir para as duas e o roteamento complica.
3. **Deploy em lockstep** (produtor e consumidores juntos): aceitavel so dentro do monolito modular, onde tudo ja vai junto.

## Contrato social e rastreio de uso
- Combine prazo de descontinuacao com os consumidores e avise.
- Rastreie quem ainda usa o antigo: metrica por endpoint/versao e por cliente (header `X-Client-Id`, consumidor do token).
- Remova so quando o uso chegar a zero.

## Eventos
Mesmas regras: campo novo e opcional; para quebra, publique `NomeEvento` v2 em paralelo (topico `.v2`) ate os consumidores migrarem.

## Saida
Classifique a mudanca (`expansao segura` | `quebra estrutural` | `quebra semantica`), consumidores afetados, estrategia e passos de migracao com prazos.
