---
name: ms-deploy-containers
description: "Define como implantar o monolito e os servicos: execucao isolada, containers Docker, infraestrutura como codigo, deploy sem downtime, gestao de estado desejado e quando (nao) usar Kubernetes, FaaS ou PaaS. Use sempre que o usuario falar em Docker, docker-compose, Kubernetes, deploy, ambientes, hospedagem ou infraestrutura."
---

# Deploy

Base: cap. 8 (p. 276-346): de logico para fisico (instancias, banco, ambientes), principios (execucao isolada, automacao, IaC, zero downtime, estado desejado), opcoes de deploy e a discussao sobre Kubernetes.

## Principios aplicados
- **Isolamento**: um servico por container; sem dois servicos dividindo processo ou banco.
- **Automacao total**: nenhum passo manual de deploy.
- **IaC**: compose/Helm/Terraform versionados no repositorio.
- **Zero downtime**: rolling update com readiness probe (Actuator `/actuator/health/readiness`), graceful shutdown (`server.shutdown=graceful`), migracoes de banco retrocompativeis (expandir antes, contrair depois).
- **Estado desejado**: a plataforma garante N instancias saudaveis; voce declara, ela converge.

## Imagens Spring
- `./mvnw spring-boot:build-image` (Buildpacks) ou Dockerfile em camadas com JRE enxuto.
- Configuracao por variaveis de ambiente; nada de segredo na imagem.
- Limites de memoria coerentes com a JVM (`-XX:MaxRAMPercentage`).

## Escolha de plataforma
- Monolito + poucos servicos, time pequeno: Docker Compose em VM ou PaaS gerenciado ja resolve. Newman alerta que Kubernetes tem custo alto de operacao; para poucas pecas, prefira plataforma gerenciada.
- Em Kubernetes: discovery e load balancing nativos (Service), o que torna Eureka opcional (`ms-service-discovery-eureka`); ainda precisa de gateway/ingress na borda.
- FaaS: bom para tarefas pontuais e de carga irregular (ex.: processamento de upload), nao para o nucleo.

## Banco por ambiente
Cada servico com seu banco/schema em todos os ambientes; dados de teste por migracao/seed, nunca copia de producao com dados pessoais.

## Saida
`docker-compose.yml` (local) e manifesto do ambiente alvo com: servicos, healthchecks, variaveis, dependencias, recursos.
