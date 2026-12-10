---
description: "Audits the boundaries between modules/services and classifies the couplings found"
argument-hint: "[optional module]"
---

Use the `ms-boundary-reviewer` agent to audit the project's boundaries (focus: `$ARGUMENTS`, if provided).
Then, for the 3 most serious findings, propose the concrete fix (diff or steps) following `ms-coupling-cohesion` and `ms-data-decomposition`. Do not apply changes without confirmation.
