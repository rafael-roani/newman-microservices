---
description: "Runs the production-readiness checklist on a module or service"
argument-hint: "<module or service>"
---

Assess whether `$ARGUMENTS` is ready for production using the `ms-service-checklist` skill, with real evidence from the code for each item.
For the resilience and security items, use the `ms-resilience-reviewer` and `ms-security-reviewer` agents.
Deliver: the checklist filled in (OK / missing / n.a.), the blockers for production, and a prioritized action plan.
