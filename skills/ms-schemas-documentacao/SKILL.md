---
name: ms-schemas-documentacao
description: "Define e mantem schemas e documentacao de servicos: OpenAPI para HTTP, AsyncAPI/classes versionadas para eventos, verificacao de contrato no CI e um catalogo de servicos para humanos. Use quando o usuario documentar API, gerar OpenAPI, descrever eventos, ou quiser saber quais servicos/contratos existem."
---

# Schemas e documentacao de servicos

Base: cap. 5, "Schemas" (p. 182-185) e "Documenting Services" (p. 217-221): schemas explicitos ajudam a detectar quebras estruturais, e o ideal e um sistema que se descreve sozinho (registro + metadados agregados em um portal).

## HTTP
- `springdoc-openapi` para gerar o contrato a partir do codigo, ou contrato primeiro (OpenAPI escrito) com geracao de stubs. Escolha um e mantenha.
- Publique o `openapi.json` versionado como artefato do build.
- No CI, compare com a versao publicada anterior e falhe em quebra nao aprovada.

## Eventos
- Classes `record` publicas por evento, com campo `versao`.
- Documente em AsyncAPI (topico, chave, payload, exemplos) ou, no minimo, um markdown por evento gerado a partir das classes.
- Se usar Avro/Protobuf com registry de schema, ative checagem de compatibilidade.

## Sistema que se descreve
- `/actuator/info` com nome, versao, commit, dono, link do contrato.
- Spring Modulith `Documenter` gera diagramas e canvas por modulo; publique no repositorio (`docs/modulos`).
- Um indice `docs/servicos.md` com: servico, dono, contratos, eventos publicados/consumidos, dashboards.
