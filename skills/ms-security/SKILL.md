---
name: ms-security
description: "Applies Newman's security principles to Spring modules and services: least privilege, defense in depth, automation, credential and secret management, patching, backups, implicit trust vs zero trust and protection of data in transit and at rest (including data protection law (GDPR/LGPD)). Use whenever the user deals with secrets, passwords, keys, TLS, encryption, personal data, database permissions or a security review."
---

# Security

Base: ch. 11 (p. 431-465): principles (least privilege, defense in depth, automation, security in the delivery process), the five functions (identify, protect, detect, respond, recover), fundamentals (credentials, patching, backups, rebuilding), implicit trust vs zero trust and data protection.

## Principles applied
- **Least privilege**: a database user per module/service with access only to its own schema; tokens with minimal scopes; credentials with short validity.
- **Defense in depth**: the gateway validates the token AND the service validates it again; the internal network is not considered safe by itself.
- **Automation**: dependency scanning (OWASP Dependency-Check/Dependabot) and image scanning in the pipeline; automated patch updates.

## Credentials and secrets
- No secrets in the repository, image or versioned `application.yml`. Use environment variables injected by a vault (Vault, AWS Secrets Manager, etc.) or Spring Cloud Config with encryption.
- Rotation possible without a manual redeploy; limit the blast radius (one secret per service).
- Scan the repository for secrets (gitleaks) in CI.

## Zero trust x implicit trust
It is a spectrum. For this SaaS: start with TLS at the edge, authentication in every service (validated JWT) and private networks; mTLS between services when there is sensitive data or a client requirement.

## Data
- In transit: TLS on everything that leaves the host.
- At rest: encrypt what is sensitive, keep the minimum (do not collect what you do not need), separate personal data into a module/service with audited access (`ms-alternative-boundaries`).
- Backups tested with periodic restores; know how to rebuild the environment from scratch via IaC.

## Output
List of findings per function (identify/protect/detect/respond/recover), severity and a concrete fix in the code/config.
