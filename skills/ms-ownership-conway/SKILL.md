---
name: ms-ownership-conway
description: "Aligns architecture and organization: Conway's Law, teams aligned to flow, strong vs collective ownership, internal platform, shared services and internal open source. Use when the user divides work among people/teams/freelancers, defines the owner of a module, or notices that a module has become a bottleneck for change requests."
---

# Ownership and Conway's Law

Base: ch. 15 (p. 603-641): loosely coupled organizations, Conway's Law, team size, autonomy, strong vs collective ownership, enabling teams and platform, shared services, internal open source, orphaned services and reverse Conway.

## Practical application
- Architecture tends to copy the communication structure of whoever builds it. Design modules so that each person/team works mainly in their own.
- Every module/service has a registered **owner** (`docs/services.md`, `CODEOWNERS`). A service without an owner becomes an orphan and rots.
- Strong ownership (only the owner changes it) for central modules; collective ownership works in a small team that talks all the time.
- External contribution in the internal open source model: others send PRs, the owner reviews and decides.
- Many change requests arriving at a module from many sources = a sign of badly divided responsibility or the wrong owner.
- An internal platform (pipeline, observability, templates) reduces the cognitive load of whoever develops features.

## For a small team or solo developer
Use the same boundaries even with one person: they make it possible to hand a whole module (with a clear contract) to another person or a freelancer later.
