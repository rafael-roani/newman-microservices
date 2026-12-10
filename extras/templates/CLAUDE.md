# Projeto: <nome do SaaS>

SaaS em Java + Spring Boot construido como **monolito modular (Spring Modulith)** pronto para extrair microsservicos de forma incremental. Referencial de arquitetura: *Building Microservices* (2a ed., Sam Newman), aplicado pelas skills `ms-*` do plugin `newman-microservices`.

## Decisoes fixas
- Monolito modular primeiro. Extrair modulo so com objetivo explicito (`/ms-avaliar-extracao`).
- Eureka (descoberta) e Spring Cloud Gateway (borda) entram a partir do segundo deployable.
- Um schema e uma pasta de migracoes Flyway por modulo; proibido join/FK entre modulos.
- Comunicacao entre modulos: API publica do modulo (sincrono) ou eventos com `@ApplicationModuleListener` (assincrono), com registro de publicacao de eventos ativo.
- Processos entre modulos = sagas, nunca transacao distribuida.

## Modulos
| Modulo | Tipo | Responsabilidade | Dono |
| --- | --- | --- | --- |
| identidade | generico | usuarios e perfis | |
| seguranca | generico | autorizacao, politicas, auditoria | |
| notificacoes | generico | envio por canais plugaveis | |
| <nicho> | nicho | ... | |

## Regras para o Claude
- Antes de criar classe, decida o modulo e se ela e publica ou `internal`.
- Nunca importe `..internal..` de outro modulo; nunca exponha entidade JPA fora do modulo.
- Toda chamada remota com timeout, retry seguro e circuit breaker.
- Todo consumidor de evento idempotente.
- Mudou contrato publico? Rode `/ms-mudar-contrato` antes.
- `ModularityTests` precisa ficar verde.
- Decisao de arquitetura relevante vira ADR (`/ms-adr`).

## Comandos uteis
- Build e testes: `./mvnw verify` (ajuste para Gradle se for o caso)
- Teste de modularidade: `./mvnw test -Dtest=ModularityTests`
- Ambiente local: `docker compose up -d`
