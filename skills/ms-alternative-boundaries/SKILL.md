---
name: ms-alternative-boundaries
description: "Evaluates criteria other than the business domain for drawing module/service boundaries: volatility, data (sensitivity, under data protection law (GDPR/LGPD)), technology and organization. Use when the user hesitates between ways to split, when one part changes much more than the rest, handles sensitive data, or needs a different technology."
---

# Boundaries beyond the domain

Base: ch. 2, "Alternatives to Business Domain Boundaries" (p. 89-98) and "Mixing Models and Exceptions" (p. 98).

The business domain is the default criterion. These criteria adjust it or break ties:

| Criterion | Question | Example in this project |
| --- | --- | --- |
| Volatility | Does this part change much more than the rest? | Rules of a niche module being validated with customers |
| Data | Does it hold sensitive data that deserves its own isolation and audit? | Personal data under data protection law (GDPR/LGPD), credentials, tax data |
| Technology | Does it really need a different runtime/database? | Full-text search, heavy processing, ML |
| Organization | Will another team/person own it? | A freelancer looking after one module |

## Cautions
- Volatility alone is not enough: separating only what changes a lot, without domain cohesion, creates pass-through coupling.
- Splitting by technical layer (a "database" service, a "rules" service) is almost always a mistake.
- It is normal to mix criteria: domain first, then isolate a piece for sensitive data.

## Output
For each candidate boundary: main criterion, secondary criteria, coupling risk created, recommendation.
