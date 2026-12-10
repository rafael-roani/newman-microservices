---
name: ms-service-discovery-eureka
description: "Configura descoberta de servicos com Spring Cloud Netflix Eureka (servidor, clientes, health, chamadas via load balancer) e decide quando ela e necessaria. Use sempre que o usuario mencionar Eureka, service discovery, registro de servicos, nomes de servico, ou estiver subindo o segundo deployable."
---

# Service discovery com Eureka

Base: cap. 5, "Service Discovery" (p. 201-207). Newman compara DNS, registros dinamicos (ZooKeeper, Consul, etcd/Kubernetes) e lembra de expor essa informacao tambem para humanos. O livro nao trata do Eureka especificamente; ele cumpre o papel de registro dinamico no ecossistema Spring Cloud.

## Esclarecimento importante
- **Eureka = registro e descoberta de servicos.** Os servicos se registram e consultam onde os outros estao.
- **Gateway = Spring Cloud Gateway**, que usa o Eureka para rotear (`lb://nome-servico`). Sao dois componentes diferentes.

## Quando usar
- So a partir do segundo deployable. No monolito modular nao ha o que descobrir.
- Em Kubernetes, o proprio Service/DNS do cluster ja resolve descoberta; Eureka vira redundante. Avalie antes de manter os dois.
- Fora de Kubernetes (VMs, Docker Compose, PaaS simples), Eureka e uma escolha razoavel.

## Servidor
Projeto `discovery-server` com `spring-cloud-starter-netflix-eureka-server` e `@EnableEurekaServer`.
```yaml
server.port: 8761
eureka:
  client:
    register-with-eureka: false
    fetch-registry: false
```
Em producao: pelo menos 2 instancias com peer replication, ou aceite o risco e tenha cache local nos clientes.

## Clientes
`spring-cloud-starter-netflix-eureka-client` + Actuator.
```yaml
spring.application.name: faturamento-service   # este e o nome de descoberta
eureka.client.service-url.defaultZone: http://discovery:8761/eureka
eureka.instance.prefer-ip-address: true
management.endpoints.web.exposure.include: health,info
```
- Chamadas: `@LoadBalanced` RestClient/WebClient ou OpenFeign com `@FeignClient(name="faturamento-service")`.
- Health check real (banco, broker) para a instancia sair do registro quando estiver doente.

## Humanos tambem
Exponha a lista de servicos e versoes (painel do Eureka protegido, `/actuator/info` com versao e commit).

## Versoes
Use o BOM `spring-cloud-dependencies` compativel com a versao do Spring Boot (verifique a tabela de compatibilidade no site do Spring Cloud).
