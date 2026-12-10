---
description: "Assesses whether a module should become a microservice and, if so, generates the extraction plan"
argument-hint: "<module>"
---

Assess the module `$ARGUMENTS`.
1. Apply `ms-decide-microservices` with evidence from the code, and ask for the business goal if it is not in the context.
2. If the recommendation is to extract, use the `ms-extraction-planner` agent to write `docs/extractions/$ARGUMENTS.md`.
3. If not, list what to improve in the module to make it ready for a future extraction.
