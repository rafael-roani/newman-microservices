---
name: ms-authn-authz
description: "Implements authentication and authorization in modular monoliths and Spring microservices: SSO with an OIDC provider, JWT validation at the gateway and in services (Spring Security Resource Server), token propagation, decentralized fine-grained authorization and prevention of the 'confused deputy'. Use whenever the user configures login, OAuth2/OIDC, JWT, Keycloak, roles, permissions, multi-tenancy or authenticated service-to-service calls."
---

# Authentication and authorization

Base: ch. 11, "Authentication and Authorization" (p. 465-479): human and service-to-service authentication, SSO, SSO gateway, fine-grained authorization, the "confused deputy" problem, centralized vs. decentralized authorization, and JWT.

## Recommended architecture
- **Human identity** in an OIDC provider (Keycloak, Auth0, Cognito...). The generic `identity` module keeps the user's profile and business data, not passwords, if the provider handles login.
- **Gateway** validates the JWT and passes it on (`TokenRelay`); it does not decide business permission rules.
- **Each service** is `oauth2ResourceServer().jwt()` and decides fine-grained authorization locally, with domain context. Newman recommends decentralizing: only the service knows whether "this user may see this invoice".

## Confused deputy
An intermediary service with broad powers can be induced to access data the original user could not. Mitigate by propagating the user's token (or an exchanged token with the same subject) and checking in the final service: `invoice.customerId == jwt.sub/tenant`. Never trust `customerId` coming only in the request body.

## Service-to-service
- Call on behalf of the user: propagate the user's JWT.
- Call by the system itself (job, saga): client credentials with a scope specific to the service.
- Optional: mTLS to guarantee the caller's identity.

## JWT
- Validate signature, `iss`, `aud`, expiration; short-lived tokens.
- Keep few claims (sub, tenant, coarse scopes/roles); fine-grained permission stays in the service.
- Multi-tenancy: `tenant_id` in the token and a mandatory filter on every data access.

## In Spring
```java
@Bean SecurityFilterChain api(HttpSecurity http) throws Exception {
  return http.authorizeHttpRequests(a -> a.anyRequest().authenticated())
             .oauth2ResourceServer(o -> o.jwt(Customizer.withDefaults()))
             .build();
}
```
Fine-grained authorization with `@PreAuthorize` calling a module's policy bean (`@invoicePolicy.canView(#id, authentication)`).
