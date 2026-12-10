# newman-microservices

Plugin para Claude Code com **37 skills, 7 agentes e 10 comandos** que transformam as ideias de *Building Microservices* (2a ed., Sam Newman) em orientacoes praticas para **Java + Spring Boot**.

Arquitetura alvo: **monolito modular com Spring Modulith** (modulos genericos como identidade, seguranca e notificacoes + modulos de nicho plugaveis), preparado para extrair microsservicos aos poucos, com **Eureka** para descoberta e **Spring Cloud Gateway** na borda.

> As skills sao resumos e orientacoes escritos para este projeto, com referencia de capitulo e pagina da 2a edicao para consulta. Elas nao substituem o livro.
>
> Projeto nao oficial, sem afiliacao com Sam Newman ou com a O'Reilly Media.

## Instalacao

### Opcao A: copiar para o projeto (mais simples)
Na raiz do seu projeto:
```bash
mkdir -p .claude
cp -r newman-microservices/skills   .claude/skills
cp -r newman-microservices/agents   .claude/agents
cp -r newman-microservices/commands .claude/commands
cp newman-microservices/extras/templates/CLAUDE.md ./CLAUDE.md   # edite os modulos
```

### Opcao B: como plugin (GitHub)
No Claude Code:
```
/plugin marketplace add rafael-roani/newman-microservices
/plugin install newman-microservices@newman-microservices
```
Como plugin, os comandos e skills ficam com o prefixo do plugin (`newman-microservices:ms-...`).

Todos os nomes comecam com `ms-` para nao colidir com comandos de outros plugins que voce ja usa.

## Primeiros passos sugeridos
1. Copie `extras/templates/CLAUDE.md` para a raiz do projeto e preencha a tabela de modulos.
2. `/ms-event-storming <dominio do primeiro modulo de nicho>`
3. `/ms-novo-modulo identidade generico` (e os demais genericos)
4. Garanta o teste `ModularityTests` no CI.
5. Quando houver motivo para o segundo deployable: `/ms-avaliar-extracao <modulo>` e depois `/ms-setup-discovery-gateway`.

## Comandos
| Comando | O que faz |
| --- | --- |
| `/ms-novo-modulo` | Cria modulo generico ou de nicho no padrao Spring Modulith |
| `/ms-event-storming` | Event Storming guiado para descobrir contextos e agregados |
| `/ms-revisar-fronteiras` | Audita acoplamentos entre modulos |
| `/ms-avaliar-extracao` | Decide se um modulo vira servico e gera o plano |
| `/ms-setup-discovery-gateway` | Gera discovery-server (Eureka), gateway e docker-compose |
| `/ms-nova-saga` | Projeta e implementa uma saga |
| `/ms-mudar-contrato` | Planeja mudanca de API/evento sem quebrar consumidores |
| `/ms-revisao-producao` | Checklist de prontidao para producao |
| `/ms-adr` | Registra decisao de arquitetura |
| `/ms-observabilidade-setup` | Logs, metricas, tracing e alertas |

## Agentes
| Agente | Papel |
| --- | --- |
| `ms-arquiteto` | Decisoes de arquitetura; orquestra as skills |
| `ms-revisor-fronteiras` | Encontra violacoes de fronteira (somente leitura) |
| `ms-revisor-contratos` | Detecta quebras de contrato em APIs e eventos |
| `ms-especialista-sagas` | Projeta e revisa sagas |
| `ms-revisor-resiliencia` | Audita timeouts, retries, circuit breakers |
| `ms-revisor-seguranca` | Audita autenticacao, autorizacao, multi-tenant e segredos |
| `ms-planejador-extracao` | Planeja extracao com strangler fig |

## Skills

### Fundamentos e fronteiras (cap. 1, 2, 15)

- `ms-decidir-microsservicos`: Decide se uma funcionalidade, modulo ou o sistema inteiro deve virar microsservico, continuar no monolito modular ou esperar.
- `ms-monolito-modular-spring`: Estrutura e mantem o monolito modular em Java/Spring Boot com Spring Modulith (pacotes por modulo, API publica x internal, eventos entre modulos, schema por modulo, testes de verificacao).
- `ms-information-hiding`: Aplica ocultacao de informacao (information hiding) ao desenhar a API publica de um modulo ou servico: o que expor, o que esconder, DTOs x entidades, contratos estaveis.
- `ms-acoplamento-coesao`: Diagnostica e corrige acoplamento entre modulos/servicos usando a classificacao de Newman (dominio, pass-through, comum, de conteudo) e avalia coesao.
- `ms-ddd-bounded-contexts`: Modela o dominio com DDD 'na medida' (linguagem ubiqua, agregados, bounded contexts) e mapeia contextos para modulos/servicos Spring.
- `ms-event-storming`: Conduz uma sessao de Event Storming guiada (por texto) para descobrir eventos de dominio, comandos, agregados e bounded contexts de uma funcionalidade ou produto.
- `ms-fronteiras-alternativas`: Avalia criterios alternativos ao dominio para tracar fronteiras de modulos/servicos: volatilidade, dados (sensibilidade/LGPD), tecnologia e organizacao.
- `ms-modulos-plugaveis`: Projeta modulos genericos reutilizaveis (usuarios/identidade, seguranca, notificacoes) e modulos de nicho plugaveis que se comunicam entre si, com pontos de extensao em Spring, sem cair em framework interno inchado.

### Quebrar o monolito e dados (cap. 3)

- `ms-extrair-modulo`: Planeja e executa a extracao incremental de um modulo do monolito modular para um microsservico Spring Boot (strangler fig, parallel run, feature toggle, codigo primeiro x dados primeiro).
- `ms-decompor-dados`: Separa dados por modulo/servico: schema proprio, remocao de joins e FKs cruzadas, integridade sem FK, transacoes que atravessam modulos e banco de relatorios.

### Comunicacao (cap. 4 e 5)

- `ms-estilos-comunicacao`: Escolhe o estilo de comunicacao entre modulos/servicos: sincrono bloqueante, assincrono nao bloqueante, request-response, orientado a eventos ou dados comuns.
- `ms-eventos-dominio`: Desenha e implementa eventos de dominio entre modulos/servicos: conteudo do evento (completo x so ID), nomes, versionamento, publicacao confiavel com Spring Modulith e externalizacao para Kafka/RabbitMQ.
- `ms-api-rest-spring`: Desenha e implementa APIs HTTP/REST entre servicos e para clientes com Spring Boot seguindo os principios de Newman: interface explicita, agnostica de tecnologia, simples para o consumidor, sem vazar implementacao.
- `ms-evolucao-contratos`: Evolui contratos de APIs e eventos sem quebrar consumidores: mudancas de expansao, tolerant reader, deteccao de quebras no CI, coexistencia de versoes, emular a interface antiga e rastrear uso.
- `ms-reuso-codigo-libs`: Decide o que pode ser compartilhado entre modulos/servicos como biblioteca e o que deve ser duplicado, evitando o acoplamento causado por DRY excessivo.
- `ms-service-discovery-eureka`: Configura descoberta de servicos com Spring Cloud Netflix Eureka (servidor, clientes, health, chamadas via load balancer) e decide quando ela e necessaria.
- `ms-api-gateway-spring`: Configura o Spring Cloud Gateway como porta de entrada (norte-sul) com rotas via Eureka, autenticacao na borda, rate limit e CORS, evitando os maus usos descritos por Newman (agregacao, logica de negocio, reescrita de protocolo, trafego leste-oeste).
- `ms-schemas-documentacao`: Define e mantem schemas e documentacao de servicos: OpenAPI para HTTP, AsyncAPI/classes versionadas para eventos, verificacao de contrato no CI e um catalogo de servicos para humanos.

### Workflow (cap. 6)

- `ms-sagas`: Modela e implementa sagas (orquestradas ou coreografadas) para processos de negocio que atravessam modulos/servicos, com compensacoes e tratamento de falhas, em vez de transacoes distribuidas.
- `ms-idempotencia`: Torna endpoints, comandos e consumidores de eventos idempotentes (Idempotency-Key, deduplicacao por eventId, operacoes naturalmente idempotentes) para permitir retentativas seguras.

### Build, deploy e entrega (cap. 7 e 8)

- `ms-build-pipeline`: Configura integracao continua e pipeline de entrega para o monolito modular e para servicos extraidos: trunk-based, um artefato por build promovido entre ambientes, estrategia de repositorio (monorepo x multirepo) e builds por modulo.
- `ms-deploy-containers`: Define como implantar o monolito e os servicos: execucao isolada, containers Docker, infraestrutura como codigo, deploy sem downtime, gestao de estado desejado e quando (nao) usar Kubernetes, FaaS ou PaaS.
- `ms-progressive-delivery`: Separa deploy de release com feature toggles, canary, blue-green e parallel run em Spring.

### Testes (cap. 9)

- `ms-estrategia-testes`: Define a estrategia de testes para monolito modular e microsservicos: testes de unidade, de modulo/servico com Testcontainers e WireMock, poucos testes ponta a ponta, testes em producao e testes nao funcionais.
- `ms-contract-testing`: Implementa testes de contrato dirigidos pelo consumidor (CDC) entre servicos Spring com Spring Cloud Contract ou Pact, inclusive para mensagens.

### Observabilidade e seguranca (cap. 10 e 11)

- `ms-observabilidade`: Implementa observabilidade em Spring Boot: logs estruturados agregados com correlacao, metricas Micrometer, tracing distribuido (Micrometer Tracing/OpenTelemetry), SLOs, alertas e monitoramento semantico.
- `ms-seguranca`: Aplica os principios de seguranca de Newman a modulos e servicos Spring: menor privilegio, defesa em profundidade, automacao, gestao de credenciais e segredos, patching, backups, confianca implicita x zero trust e protecao de dados em transito e em repouso (incluindo LGPD).
- `ms-autenticacao-autorizacao`: Implementa autenticacao e autorizacao em monolito modular e microsservicos Spring: SSO com provedor OIDC, validacao de JWT no gateway e nos servicos (Spring Security Resource Server), propagacao do token, autorizacao fina descentralizada e prevencao do 'confused deputy'.

### Resiliencia e escala (cap. 12 e 13)

- `ms-resiliencia`: Aplica padroes de estabilidade com Resilience4j/Spring: timeouts, retries com backoff, bulkheads, circuit breakers, isolamento, redundancia e degradacao graciosa de funcionalidade.
- `ms-cap-consistencia`: Decide entre consistencia e disponibilidade (CAP) por funcionalidade quando ha dados replicados ou distribuidos entre modulos/servicos, e define onde aceitar consistencia eventual.
- `ms-chaos-engineering`: Planeja game days e experimentos de caos controlados para validar resiliencia de servicos Spring, e conduz postmortems sem culpa.
- `ms-escala`: Escolhe como escalar um modulo/servico pelos quatro eixos de Newman: vertical, duplicacao horizontal, particionamento de dados e decomposicao funcional, comecando pelo mais simples.
- `ms-cache`: Projeta cache em Spring (Caffeine, Redis, HTTP caching) para desempenho, escala e robustez: onde cachear (cliente, servidor, requisicao), invalidacao (TTL, eventos), frescor e riscos.

### Pessoas e arquitetura (cap. 14 a 16 e posfacio)

- `ms-ui-bff`: Organiza a camada de interface e sua integracao com servicos: backend for frontend (BFF), gateway agregador central (e por que evitar), GraphQL, micro frontends e decomposicao por pagina/widget.
- `ms-ownership-conway`: Alinha arquitetura e organizacao: Lei de Conway, times alinhados a fluxo, propriedade forte x coletiva, plataforma interna, servicos compartilhados e codigo aberto interno.
- `ms-arquiteto-evolutivo`: Aplica a visao de arquiteto evolutivo: metas estrategicas, principios e praticas, padroes minimos obrigatorios (monitoramento, interfaces, seguranca arquitetural), governanca por caminho pavimentado (exemplares e template de servico), divida tecnica e excecoes, registrando decisoes em ADRs.
- `ms-checklist-servico`: Checklist de prontidao para criar um novo modulo ou colocar um servico extraido em producao, cobrindo todos os temas do livro (fronteira, dados, contratos, comunicacao, testes, build, deploy, observabilidade, seguranca, resiliencia, dono).

## Extras
- `extras/templates/CLAUDE.md`: regras do projeto para o Claude.
- `extras/templates/adr-0000-template.md`: copie para `docs/adr/`.
- `extras/templates/servicos.md`: catalogo de modulos/servicos (`docs/servicos.md`).
- `extras/hooks/`: hook opcional que avisa o Claude quando um arquivo Java importa `.internal.` de outro modulo. Para ativar como plugin, mova a pasta para `hooks/` na raiz do plugin. Precisa de `bash` (no Windows, Git Bash). O teste `ApplicationModules.verify()` continua sendo a verificacao oficial.

## Observacoes tecnicas
- Eureka faz descoberta; o gateway e o Spring Cloud Gateway. Em Kubernetes, a descoberta nativa pode dispensar o Eureka.
- A partir do Spring Cloud 2025.0, o gateway usa `spring-cloud-starter-gateway-server-webflux` (ou `-webmvc`) e propriedades em `spring.cloud.gateway.server.webflux.*`.
- Verifique versoes compativeis de Spring Boot, Spring Cloud e Spring Modulith antes de gerar codigo.
