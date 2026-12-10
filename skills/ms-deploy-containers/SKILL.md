---
name: ms-deploy-containers
description: "Defines how to deploy the monolith and the services: isolated execution, Docker containers, infrastructure as code, zero-downtime deployment, desired-state management and when (not) to use Kubernetes, FaaS or PaaS. Use whenever the user mentions Docker, docker-compose, Kubernetes, deployment, environments, hosting or infrastructure."
---

# Deploy

Base: ch. 8 (p. 276-346): from logical to physical (instances, database, environments), principles (isolated execution, automation, IaC, zero downtime, desired state), deployment options and the discussion on Kubernetes.

## Applied principles
- **Isolation**: one service per container; no two services sharing a process or a database.
- **Full automation**: no manual deployment step.
- **IaC**: compose/Helm/Terraform versioned in the repository.
- **Zero downtime**: rolling update with a readiness probe (Actuator `/actuator/health/readiness`), graceful shutdown (`server.shutdown=graceful`), backward-compatible database migrations (expand before, contract after).
- **Desired state**: the platform keeps N healthy instances; you declare, it converges.

## Spring images
- `./mvnw spring-boot:build-image` (Buildpacks) or a layered Dockerfile with a slim JRE.
- Configuration through environment variables; no secrets in the image.
- Memory limits consistent with the JVM (`-XX:MaxRAMPercentage`).

## Choosing a platform
- Monolith + a few services, small team: Docker Compose on a VM or a managed PaaS already solves it. Newman warns that Kubernetes has a high operating cost; for a few pieces, prefer a managed platform.
- On Kubernetes: discovery and load balancing are native (Service), which makes Eureka optional (`ms-service-discovery-eureka`); you still need a gateway/ingress at the edge.
- FaaS: good for one-off tasks and irregular load (e.g. upload processing), not for the core.

## Database per environment
Each service with its own database/schema in every environment; test data via migration/seed, never a copy of production with personal data.

## Output
`docker-compose.yml` (local) and a manifest for the target environment with: services, healthchecks, variables, dependencies, resources.
