---
name: ms-build-pipeline
description: "Configura integracao continua e pipeline de entrega para o monolito modular e para servicos extraidos: trunk-based, um artefato por build promovido entre ambientes, estrategia de repositorio (monorepo x multirepo) e builds por modulo. Use sempre que o usuario configurar CI/CD, GitHub Actions/GitLab CI, estrategia de branches, Maven/Gradle multi-modulo ou repositorios."
---

# Build, CI e pipeline

Base: cap. 7 (p. 250-275): CI de verdade, modelos de branch, pipelines e entrega continua, criacao de artefatos e mapeamento de codigo para builds (repo gigante, um repo por servico, monorepo).

## CI de verdade
- Integre na branch principal pelo menos diariamente; branches curtas (horas/1-2 dias).
- Build quebrado e prioridade numero um.
- Suite de testes rapida o bastante para rodar a cada push.

## Artefato unico
Construa **uma vez** (jar/imagem com tag do commit) e promova o mesmo artefato por todos os ambientes. Configuracao por ambiente fica fora do artefato (variaveis, config server, secrets).

## Pipeline sugerido
1. Compilar + testes unitarios + `ApplicationModules.verify()`
2. Testes de modulo/servico (Testcontainers)
3. Verificacao de contratos (OpenAPI diff, testes de contrato)
4. Analise de seguranca de dependencias e da imagem
5. Construir imagem e publicar
6. Deploy em staging + smoke tests
7. Deploy em producao (progressivo: `ms-progressive-delivery`)

## Repositorio
- Fase monolito modular: **monorepo** natural (um build Gradle/Maven multi-modulo ou um projeto com pacotes).
- Ao extrair servicos: Newman descreve vantagens e custos de multirepo e monorepo. Num time pequeno, monorepo com builds independentes por pasta (pipeline disparado por caminho alterado) costuma ser o mais simples; nao amarre todos os servicos em um build unico, pois isso destroi o deploy independente.
- Cada servico extraido tem seu proprio pipeline e pode ir para producao sozinho.

## Saida
Arquivo de pipeline (ex.: `.github/workflows/<servico>.yml`) com estagios acima, filtros de caminho e cache de dependencias.
