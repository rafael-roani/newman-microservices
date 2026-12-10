---
description: "Cria um novo modulo (generico ou de nicho) no monolito modular Spring Modulith"
argument-hint: "<nome-do-modulo> [generico|nicho] [descricao]"
---

Crie o modulo `$ARGUMENTS` no monolito modular.

1. Se o dominio do modulo nao estiver claro, conduza uma mini sessao com a skill `ms-event-storming` antes de gerar codigo.
2. Siga `ms-monolito-modular-spring` e `ms-information-hiding`: pacote raiz do modulo com API publica (interface), DTOs `record`, eventos publicos; todo o resto em `internal`.
3. Se for modulo de nicho, siga `ms-modulos-plugaveis`: depende apenas de APIs/eventos dos genericos, usa pontos de extensao, fica atras de `@ConditionalOnProperty(prefix = "modulos", name = "<nome>.ativo")`.
4. Crie `package-info.java` com `@ApplicationModule` e `allowedDependencies`.
5. Crie migracao Flyway em `db/migration/<modulo>` com schema proprio.
6. Crie teste `@ApplicationModuleTest` basico e garanta que `ModularityTests` continua verde.
7. Atualize `docs/servicos.md` (modulo, dono, API, eventos).
Mostre a arvore de arquivos criada ao final.
