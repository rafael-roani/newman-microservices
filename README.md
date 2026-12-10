# newman-microservices

Claude Code plugin with **37 skills, 7 agents and 10 commands** that turn the ideas of *Building Microservices* (2nd ed., Sam Newman) into practical guidance for **Java + Spring Boot**.

Target architecture: **modular monolith with Spring Modulith** (generic modules such as identity, security and notifications, plus pluggable niche modules), prepared to extract microservices gradually, with **Eureka** for discovery and **Spring Cloud Gateway** at the edge.

> The skills are summaries and guidance written for this project, with a chapter and page reference to the 2nd edition for consultation. They do not replace the book.
>
> Unofficial project, not affiliated with Sam Newman or O'Reilly Media.

## Installation

### Option A: copy into the project (simplest)
From your project root:
```bash
mkdir -p .claude
cp -r newman-microservices/skills   .claude/skills
cp -r newman-microservices/agents   .claude/agents
cp -r newman-microservices/commands .claude/commands
cp newman-microservices/extras/templates/CLAUDE.md ./CLAUDE.md   # edit the modules
```

### Option B: as a plugin (GitHub)
In Claude Code:
```
/plugin marketplace add rafael-roani/newman-microservices
/plugin install newman-microservices@newman-microservices
```
As a plugin, the commands and skills get the plugin prefix (`newman-microservices:ms-...`).

All names start with `ms-` so they do not collide with commands from other plugins you already use.

## Suggested first steps
1. Copy `extras/templates/CLAUDE.md` to the project root and fill in the modules table.
2. `/ms-event-storming <domain of the first niche module>`
3. `/ms-new-module identity generic` (and the other generic modules)
4. Make sure the `ModularityTests` test runs in CI.
5. When there is a reason for a second deployable: `/ms-assess-extraction <module>`, then `/ms-setup-discovery-gateway`.

## Commands
| Command | What it does |
| --- | --- |
| `/ms-new-module` | Creates a generic or niche module in the Spring Modulith pattern |
| `/ms-event-storming` | Guided Event Storming to discover contexts and aggregates |
| `/ms-review-boundaries` | Audits couplings between modules |
| `/ms-assess-extraction` | Decides whether a module becomes a service and generates the plan |
| `/ms-setup-discovery-gateway` | Generates discovery-server (Eureka), gateway and docker-compose |
| `/ms-new-saga` | Designs and implements a saga |
| `/ms-change-contract` | Plans an API or event change without breaking consumers |
| `/ms-production-review` | Production-readiness checklist |
| `/ms-adr` | Records an architecture decision |
| `/ms-observability-setup` | Logs, metrics, tracing and alerts |

## Agents
| Agent | Role |
| --- | --- |
| `ms-architect` | Architecture decisions; orchestrates the skills |
| `ms-boundary-reviewer` | Finds boundary violations (read-only) |
| `ms-contract-reviewer` | Detects contract breaks in APIs and events |
| `ms-saga-specialist` | Designs and reviews sagas |
| `ms-resilience-reviewer` | Audits timeouts, retries and circuit breakers |
| `ms-security-reviewer` | Audits authentication, authorization, multi-tenancy and secrets |
| `ms-extraction-planner` | Plans an extraction with strangler fig |

## Skills

### Foundations and boundaries (ch. 1, 2, 15)

- `ms-decide-microservices`: Decides whether a feature, module or the whole system should become a microservice, stay in the modular monolith, or wait.
- `ms-modular-monolith-spring`: Structures and maintains the modular monolith in Java/Spring Boot with Spring Modulith (packages per module, public API vs internal, events between modules, one schema per module, verification tests).
- `ms-information-hiding`: Applies information hiding when designing the public API of a module or service: what to expose, what to hide, DTOs vs entities, stable contracts.
- `ms-coupling-cohesion`: Diagnoses and fixes coupling between modules/services using Newman's classification (domain, pass-through, common, content) and assesses cohesion.
- `ms-ddd-bounded-contexts`: Models the domain with DDD "as needed" (ubiquitous language, aggregates, bounded contexts) and maps contexts to Spring modules/services.
- `ms-event-storming`: Runs a guided (text-based) Event Storming session to discover the domain events, commands, aggregates and bounded contexts of a feature or product.
- `ms-alternative-boundaries`: Evaluates criteria other than the domain for drawing module/service boundaries: volatility, data (sensitivity, data protection law (GDPR/LGPD)), technology and organization.
- `ms-pluggable-modules`: Designs reusable generic modules (users/identity, security, notifications) and pluggable niche modules that communicate with each other, with Spring extension points, without growing into a bloated internal framework.

### Breaking up the monolith and data (ch. 3)

- `ms-extract-module`: Plans and executes the incremental extraction of a module from the modular monolith into a Spring Boot microservice (strangler fig, parallel run, feature toggle, code first vs data first).
- `ms-data-decomposition`: Separates data by module/service: own schema, removal of cross-module joins and FKs, integrity without FKs, transactions that cross modules, and the reporting database.

### Communication (ch. 4 and 5)

- `ms-communication-styles`: Chooses the communication style between modules/services: synchronous blocking, asynchronous non-blocking, request-response, event-driven or shared data.
- `ms-domain-events`: Designs and implements domain events between modules/services: event content (full vs ID only), names, versioning, reliable publication with Spring Modulith, and externalization to Kafka/RabbitMQ.
- `ms-api-rest-spring`: Designs and implements HTTP/REST APIs between services and for clients with Spring Boot, following Newman's principles: explicit interface, technology-agnostic, simple for the consumer, without leaking implementation.
- `ms-contract-evolution`: Evolves API and event contracts without breaking consumers: expansion changes, tolerant reader, breaking-change detection in CI, coexistence of versions, emulating the old interface and tracking usage.
- `ms-code-reuse-libs`: Decides what can be shared between modules/services as a library and what should be duplicated, avoiding the coupling caused by excessive DRY.
- `ms-service-discovery-eureka`: Configures service discovery with Spring Cloud Netflix Eureka (server, clients, health, calls through the load balancer) and decides when it is needed.
- `ms-api-gateway-spring`: Configures Spring Cloud Gateway as the entry point (north-south) with routes via Eureka, authentication at the edge, rate limiting and CORS, avoiding the misuses described by Newman (aggregation, business logic, protocol rewriting, east-west traffic).
- `ms-schemas-documentation`: Defines and maintains service schemas and documentation: OpenAPI for HTTP, AsyncAPI or versioned classes for events, contract verification in CI, and a service catalog for humans.

### Workflow (ch. 6)

- `ms-sagas`: Models and implements sagas (orchestrated or choreographed) for business processes that cross modules/services, with compensations and failure handling, instead of distributed transactions.
- `ms-idempotency`: Makes endpoints, commands and event consumers idempotent (Idempotency-Key, deduplication by eventId, naturally idempotent operations) so that retries are safe.

### Build, deploy and delivery (ch. 7 and 8)

- `ms-build-pipeline`: Sets up continuous integration and a delivery pipeline for the modular monolith and for extracted services: trunk-based development, one artifact per build promoted across environments, repository strategy (monorepo vs multirepo) and per-module builds.
- `ms-deploy-containers`: Defines how to deploy the monolith and services: isolated execution, Docker containers, infrastructure as code, zero-downtime deployment, desired-state management, and when (not) to use Kubernetes, FaaS or PaaS.
- `ms-progressive-delivery`: Separates deploy from release with feature toggles, canary, blue-green and parallel run in Spring.

### Testing (ch. 9)

- `ms-testing-strategy`: Defines the testing strategy for modular monoliths and microservices: unit tests, module/service tests with Testcontainers and WireMock, few end-to-end tests, testing in production and non-functional tests.
- `ms-contract-testing`: Implements consumer-driven contract (CDC) tests between Spring services with Spring Cloud Contract or Pact, including for messages.

### Observability and security (ch. 10 and 11)

- `ms-observability`: Implements observability in Spring Boot: structured logs aggregated with correlation, Micrometer metrics, distributed tracing (Micrometer Tracing/OpenTelemetry), SLOs, alerts and semantic monitoring.
- `ms-security`: Applies Newman's security principles to Spring modules and services: least privilege, defense in depth, automation, credential and secret management, patching, backups, implicit trust vs zero trust, and protection of data in transit and at rest (including GDPR/LGPD).
- `ms-authn-authz`: Implements authentication and authorization in modular monoliths and Spring microservices: SSO with an OIDC provider, JWT validation at the gateway and in the services (Spring Security Resource Server), token propagation, decentralized fine-grained authorization, and prevention of the "confused deputy".

### Resilience and scale (ch. 12 and 13)

- `ms-resilience`: Applies stability patterns with Resilience4j/Spring: timeouts, retries with backoff, bulkheads, circuit breakers, isolation, redundancy and graceful degradation of functionality.
- `ms-cap-consistency`: Decides between consistency and availability (CAP) per feature when data is replicated or distributed across modules/services, and defines where eventual consistency is acceptable.
- `ms-chaos-engineering`: Plans game days and controlled chaos experiments to validate the resilience of Spring services, and runs blameless postmortems.
- `ms-scaling`: Chooses how to scale a module/service along Newman's four axes: vertical, horizontal duplication, data partitioning and functional decomposition, starting with the simplest.
- `ms-cache`: Designs caching in Spring (Caffeine, Redis, HTTP caching) for performance, scale and robustness: where to cache (client, server, request), invalidation (TTL, events), freshness and risks.

### People and architecture (ch. 14 to 16 and afterword)

- `ms-ui-bff`: Organizes the interface layer and its integration with services: backend for frontend (BFF), central aggregating gateway (and why to avoid it), GraphQL, micro frontends, and decomposition by page/widget.
- `ms-ownership-conway`: Aligns architecture and organization: Conway's Law, teams aligned to flow, strong vs collective ownership, internal platform, shared services and internal open source.
- `ms-evolutionary-architect`: Applies the evolutionary architect's view: strategic goals, principles and practices, mandatory minimum standards (monitoring, interfaces, architectural security), governance through a paved road (exemplars and service template), technical debt and exceptions, recording decisions in ADRs.
- `ms-service-checklist`: Readiness checklist for creating a new module or putting an extracted service into production, covering all topics of the book (boundary, data, contracts, communication, testing, build, deploy, observability, security, resilience, owner).

## Extras
- `extras/templates/CLAUDE.md`: project rules for Claude.
- `extras/templates/adr-0000-template.md`: copy to `docs/adr/`.
- `extras/templates/services.md`: catalog of modules/services (`docs/services.md`).
- `extras/hooks/`: optional hook that warns Claude when a Java file imports `.internal.` from another module. To enable it as a plugin, move the folder to `hooks/` at the plugin root. Requires `bash` (on Windows, Git Bash). The `ApplicationModules.verify()` test remains the official check.

## Technical notes
- Eureka does discovery; the gateway is Spring Cloud Gateway. On Kubernetes, native discovery may make Eureka unnecessary.
- From Spring Cloud 2025.0, the gateway uses `spring-cloud-starter-gateway-server-webflux` (or `-webmvc`) and properties under `spring.cloud.gateway.server.webflux.*`.
- Check compatible versions of Spring Boot, Spring Cloud and Spring Modulith before generating code.

## License

MIT, see [LICENSE](LICENSE). The license covers the text and code in this repository, not the book it refers to.
