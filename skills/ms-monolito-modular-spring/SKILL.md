---
name: ms-monolito-modular-spring
description: "Estrutura e mantem o monolito modular em Java/Spring Boot com Spring Modulith (pacotes por modulo, API publica x internal, eventos entre modulos, schema por modulo, testes de verificacao). Use sempre que o usuario criar/organizar modulos, pacotes, perguntar onde colocar uma classe, configurar Spring Modulith, ou quando o codigo de um modulo acessar classes ou tabelas de outro."
---

# Monolito modular com Spring Boot + Spring Modulith

Base: cap. 1, "The Modular Monolith" (p. 34-35). Newman aponta o monolito modular como escolha excelente para muitas organizacoes, e alerta que o ponto fraco costuma ser o **banco nao estar dividido** como o codigo, o que dificulta extrair depois. Este projeto resolve isso desde o inicio.

## Estrutura de pacotes
```
com.<org>.<app>
 ├─ Application.java
 ├─ identidade/            <- modulo generico (usuarios)
 │   ├─ IdentidadeApi.java       (API publica: interface/fachada)
 │   ├─ UsuarioCriado.java       (evento publico)
 │   ├─ dto/                     (DTOs publicos, records)
 │   └─ internal/                (TUDO o resto: entidades, repos, services)
 ├─ seguranca/
 ├─ notificacoes/
 └─ <nicho>/               <- modulos de nicho plugaveis
```
Regras:
- Cada pacote direto abaixo do pacote raiz e um modulo (convencao do Spring Modulith).
- Outros modulos so podem usar o pacote raiz do modulo (API + eventos + dto). `internal` e privado.
- Entidades JPA nunca saem do modulo. Exponha `record` DTOs.
- Para expor um subpacote extra, use `@NamedInterface` em `package-info.java`.
- Declare dependencias permitidas com `@ApplicationModule(allowedDependencies = {...})` no `package-info.java` do modulo.

## Verificacao obrigatoria (teste)
```java
class ModularityTests {
    ApplicationModules modules = ApplicationModules.of(Application.class);
    @Test void verifica() { modules.verify(); }              // ciclos e acesso a internal
    @Test void documenta() { new Documenter(modules).writeDocumentation(); }
}
```
Este teste roda no CI. Quebrou = fronteira violada; corrija o design, nao o teste.

## Comunicacao entre modulos
- Consulta sincrona: chamar a API publica do outro modulo (interface Java).
- Reacao a fatos: publicar evento (`ApplicationEventPublisher`) e ouvir com `@ApplicationModuleListener` (assincrono, transacional, nova transacao).
- Ative o registro de publicacao de eventos (`spring-modulith-starter-jpa` ou jdbc) para nao perder eventos se o listener falhar. Isso tambem prepara a externalizacao para Kafka/RabbitMQ (`@Externalized`) quando o modulo virar servico.

## Banco por modulo
- Um schema (ou prefixo de tabela) por modulo; migracoes Flyway separadas por modulo (`db/migration/<modulo>`).
- Proibido: join, FK ou query entre schemas de modulos diferentes. Precisa do dado? Pegue pela API ou mantenha copia local alimentada por evento.
- Usuario de banco por modulo, se possivel, com permissao so no proprio schema (prepara a separacao fisica).

## Testes de modulo
Use `@ApplicationModuleTest` para subir so o modulo e suas dependencias diretas; use `Scenario` para testar publicacao/consumo de eventos.

## Ao revisar codigo
Sinalize: import de `..internal..` de outro modulo, entidade JPA em assinatura publica, `@Transactional` atravessando modulos, repositorio de um modulo injetado em outro, tabela de um modulo referenciada em SQL de outro.

Confira nomes de artefatos e versoes no start.spring.io/site do Spring Modulith para a versao do Spring Boot usada.
