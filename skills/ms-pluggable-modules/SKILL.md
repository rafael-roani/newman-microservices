---
name: ms-pluggable-modules
description: "Designs reusable generic modules (users/identity, security, notifications) and pluggable niche modules that communicate with each other, with extension points in Spring, without falling into a bloated internal framework. Use whenever the user mentions a generic module, plugin, niche module, enabling/disabling a module per client, or reusing modules across products."
---

# Generic modules + pluggable niche modules

Base: ch. 15, "Pluggable, Modular Microservices" (p. 627-631) and ch. 5, "DRY and the Perils of Code Reuse" (p. 198-201). Newman describes the case of a central service with per-country variations and warns that internal frameworks tend to bloat and trap those who use them; he only recommends them after exhausting simpler alternatives (splitting responsibilities or changing the owner).

## Recommended design for this SaaS
1. **Generic modules are internal products with a contract**: `identity`, `security`, `notifications` expose a stable API and events and know no niche module.
2. **Dependencies always point from the niche to the generic**, never the reverse. The generic module announces to the world through events (`UserCreated`), the niche reacts.
3. **Explicit extension points** when the generic module needs niche behavior:
   ```java
   // in the notifications module (public API)
   public interface NotificationChannel { String type(); void send(Message m); }
   // in the niche module
   @Component class WhatsappNicheChannel implements NotificationChannel { ... }
   ```
   The generic module injects `List<NotificationChannel>`. No `if (niche == X)` in the generic module.
4. **Plug and unplug**: each niche module behind `@ConditionalOnProperty(prefix="modules", name="<niche>.active")` or a per-tenant feature toggle. Off = beans do not start, routes do not exist.
5. **Communication between niches**: only through public events or public API; a niche never depends on another niche's `internal`. If two niches talk too much, they may be the same context.
6. **Avoid the fat "commons" library**: technical utilities (logging, tracing, standard errors) can be a library; a shared domain model cannot.

## When to extract into services
A generic module (e.g. notifications) is a good first candidate: few inbound dependencies, a clear interface, events already exist. The niches follow when they have their own purpose (see `ms-decide-microservices`).

## Risks to watch
- Generic module accumulating niche rules -> move the rule into the niche via an extension point.
- Generic "framework" version holding back niches -> keep contracts backward compatible (`ms-contract-evolution`).
- Many change requests to the generic module coming from every niche -> sign of badly divided responsibility.
