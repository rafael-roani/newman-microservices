---
name: ms-evolutionary-architect
description: "Applies the evolutionary architect's view: strategic goals, principles and practices, minimum mandatory standards (monitoring, interfaces, architectural security), governance through the paved road (reference services and service template), technical debt and exceptions, recording decisions in ADRs. Use when the user defines project standards, creates a service template, records an architecture decision, or assesses technical debt."
---

# Evolutionary architect

Base: ch. 16 (p. 643-671): architecture as enabling change, definition of boundaries, the principle-based approach (strategic goals, principles, practices), minimum standards, governance and the paved road, technical debt and handling exceptions.

## Decision structure
1. **Strategic goals** (from the business): e.g. "ship a new niche module in weeks", "serve customers who require data protection law (GDPR/LGPD) compliance".
2. **Principles** derived from the goals: e.g. "niche modules do not change generic modules", "all personal data stays in the identity module".
3. **Practices** that implement the principles: e.g. "extension points through interfaces", "`ApplicationModules.verify()` test in CI".
Keep few principles (fewer than 10) in `docs/architecture/principles.md`.

## Minimum standards (what every module/service must meet)
- Monitoring: logs/metrics/tracing per the standard (`ms-observability`).
- Interfaces: explicit contracts and backward-compatible evolution (`ms-contract-evolution`).
- Architectural security: timeouts/circuit breakers and authentication (`ms-resilience`, `ms-authn-authz`).
Beyond that, freedom.

## Paved road
- One real **reference service** following all of the above.
- One **template** (e.g. a base Spring project with observability, security, Eureka client and ready tests) for new services/modules. Make the right thing easy, without forbidding the rest.

## ADRs
Record decisions in `docs/adr/NNNN-title.md`: context, decision, alternatives, consequences. Use the `/ms-adr` command.

## Technical debt and exceptions
Debt is a conscious choice, recorded with a plan. When an exception to a principle keeps repeating, the principle probably needs to change.
