---
name: ms-decompor-dados
description: "Separa dados por modulo/servico: schema proprio, remocao de joins e FKs cruzadas, integridade sem FK, transacoes que atravessam modulos e banco de relatorios. Use sempre que houver tabela usada por mais de um modulo, query com join entre areas, FK para tabela de outro modulo, ou necessidade de relatorio que cruza dados."
---

# Decompor dados

Base: cap. 3, "Data Decomposition Concerns" (p. 112-120) e cap. 1, "Owning Their Own State" (p. 24).

## Regras
- Cada modulo/servico e dono exclusivo do seu estado. Ninguem le ou escreve as tabelas de outro.
- Join entre dados de modulos diferentes vira: chamada a API do dono (pegando varios IDs de uma vez, nao N+1) ou copia local somente-leitura alimentada por eventos.
- FK entre schemas some. A integridade passa a ser responsabilidade do codigo: validar existencia via API na criacao, tolerar referencia que sumiu (ex.: exibir "item indisponivel"), ou impedir exclusao enquanto houver uso (soft delete, evento de "desativado").

## Desempenho
Trocar join por chamadas aumenta latencia. Mitigue com: busca em lote (`GET /produtos?ids=...`), cache local de dado pouco volatil, ou projecao local por evento.

## Transacoes
Se uma operacao precisava de uma transacao abrangendo dois modulos, ela agora e um fluxo de negocio: modele como saga (`ms-sagas`). Nao use XA/2PC.

## Relatorios
Relatorios que cruzam modulos nao leem os bancos operacionais. Use um **banco de relatorios** alimentado por eventos ou exportacao, com esquema proprio para leitura. Assim o esquema interno dos modulos continua livre para mudar.

## Spring/JPA na pratica
- Uma pasta Flyway por modulo, com `schemas` configurado por modulo.
- Referencias entre agregados de modulos diferentes: `UUID`, nunca `@ManyToOne`.
- Projecao local: entidade `ProdutoResumo` mantida por `@ApplicationModuleListener` de `ProdutoAlterado`.

## Saida
Lista de dependencias de dados cruzadas encontradas e, para cada uma, a estrategia escolhida (API, projecao por evento, saga, banco de relatorio) e o impacto.
