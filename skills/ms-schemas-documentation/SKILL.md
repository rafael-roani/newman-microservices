---
name: ms-schemas-documentation
description: "Defines and maintains service schemas and documentation: OpenAPI for HTTP, AsyncAPI/versioned classes for events, contract verification in CI and a service catalog for humans. Use when the user documents an API, generates OpenAPI, describes events, or wants to know which services/contracts exist."
---

# Service schemas and documentation

Base: ch. 5, "Schemas" (p. 182-185) and "Documenting Services" (p. 217-221): explicit schemas help detect structural breaks, and the ideal is a system that describes itself (registry + metadata aggregated in a portal).

## HTTP
- `springdoc-openapi` to generate the contract from the code, or contract first (written OpenAPI) with stub generation. Pick one and keep it.
- Publish the versioned `openapi.json` as a build artifact.
- In CI, compare with the previously published version and fail on an unapproved break.

## Events
- Public `record` classes per event, with a `version` field.
- Document in AsyncAPI (topic, key, payload, examples) or, at minimum, a markdown per event generated from the classes.
- If you use Avro/Protobuf with a schema registry, enable compatibility checking.

## A system that describes itself
- `/actuator/info` with name, version, commit, owner, link to the contract.
- Spring Modulith `Documenter` generates diagrams and canvases per module; publish them in the repository (`docs/modules`).
- An index `docs/services.md` with: service, owner, contracts, published/consumed events, dashboards.
