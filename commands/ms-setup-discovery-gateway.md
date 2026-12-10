---
description: "Gera a infraestrutura de Eureka (discovery-server) e Spring Cloud Gateway com rotas para o monolito e servicos"
argument-hint: "[servicos separados por virgula]"
---

Monte a infraestrutura de borda e descoberta para: $ARGUMENTS

1. Siga `ms-service-discovery-eureka` e `ms-api-gateway-spring`. Antes, verifique a versao do Spring Boot do projeto e use o BOM `spring-cloud-dependencies` compativel; use os nomes de artefato e prefixos de propriedade corretos para essa versao do Gateway.
2. Crie os projetos `discovery-server` e `gateway` (no mesmo repositorio, cada um com build proprio).
3. Configure o monolito e cada servico como cliente Eureka (`spring.application.name`, health real).
4. Rotas: especificas por servico primeiro, rota geral para o monolito por ultimo (strangler fig).
5. Gateway: validacao JWT com repasse do token, CORS so na borda, timeouts por rota, IDs de trace.
6. Crie/atualize `docker-compose.yml` com discovery, gateway, monolito, servicos e bancos, com healthchecks.
7. Se o projeto rodar em Kubernetes, avise que o Eureka pode ser dispensavel e pergunte antes de prosseguir.
