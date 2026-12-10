---
name: ms-build-pipeline
description: "Sets up continuous integration and a delivery pipeline for the modular monolith and for extracted services: trunk-based development, one artifact per build promoted across environments, repository strategy (monorepo vs multirepo) and per-module builds. Use whenever the user configures CI/CD, GitHub Actions/GitLab CI, branching strategy, multi-module Maven/Gradle or repositories."
---

# Build, CI and pipeline

Base: ch. 7 (p. 250-275): real CI, branching models, pipelines and continuous delivery, artifact creation, and mapping code to builds (giant repo, one repo per service, monorepo).

## Real CI
- Integrate into the main branch at least daily; short-lived branches (hours to 1-2 days).
- A broken build is priority number one.
- A test suite fast enough to run on every push.

## Single artifact
Build **once** (jar/image tagged with the commit) and promote the same artifact through all environments. Per-environment configuration stays out of the artifact (variables, config server, secrets).

## Suggested pipeline
1. Compile + unit tests + `ApplicationModules.verify()`
2. Module/service tests (Testcontainers)
3. Contract verification (OpenAPI diff, contract tests)
4. Dependency and image security analysis
5. Build image and publish
6. Deploy to staging + smoke tests
7. Deploy to production (progressive: `ms-progressive-delivery`)

## Repository
- Modular monolith phase: a **monorepo** is natural (one multi-module Gradle/Maven build, or a project with packages).
- When extracting services: Newman describes the advantages and costs of multirepo and monorepo. In a small team, a monorepo with independent builds per folder (pipeline triggered by changed path) is usually the simplest. Do not tie all services to a single build, since that destroys independent deployment.
- Each extracted service has its own pipeline and can go to production on its own.

## Output
Pipeline file (e.g. `.github/workflows/<service>.yml`) with the stages above, path filters and dependency cache.
