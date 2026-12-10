---
name: ms-autenticacao-autorizacao
description: "Implementa autenticacao e autorizacao em monolito modular e microsservicos Spring: SSO com provedor OIDC, validacao de JWT no gateway e nos servicos (Spring Security Resource Server), propagacao do token, autorizacao fina descentralizada e prevencao do 'confused deputy'. Use sempre que o usuario configurar login, OAuth2/OIDC, JWT, Keycloak, roles, permissoes, multi-tenant ou chamadas servico-a-servico autenticadas."
---

# Autenticacao e autorizacao

Base: cap. 11, "Authentication and Authorization" (p. 465-479): autenticacao humana e entre servicos, SSO, gateway de SSO, autorizacao fina, o problema do "confused deputy", autorizacao centralizada x descentralizada e JWT.

## Arquitetura recomendada
- **Identidade humana** em provedor OIDC (Keycloak, Auth0, Cognito...). O modulo generico `identidade` guarda perfil/dados de negocio do usuario, nao senhas, se o provedor fizer login.
- **Gateway** valida o JWT e o repassa (`TokenRelay`); nao decide regras de negocio de permissao.
- **Cada servico** e `oauth2ResourceServer().jwt()` e decide a autorizacao fina localmente, com o contexto do dominio. Newman recomenda descentralizar: so o servico sabe se "este usuario pode ver esta fatura".

## Confused deputy
Um servico intermediario com poderes amplos pode ser induzido a acessar dados que o usuario original nao poderia. Mitigue propagando o token do usuario (ou um token trocado com o mesmo sujeito) e verificando no servico final: `fatura.clienteId == jwt.sub/tenant`. Nunca confie em `clienteId` vindo so no corpo da requisicao.

## Servico-a-servico
- Chamada em nome do usuario: propague o JWT do usuario.
- Chamada do proprio sistema (job, saga): client credentials com escopo especifico do servico.
- Opcional: mTLS para garantir identidade do servico chamador.

## JWT
- Valide assinatura, `iss`, `aud`, expiracao; tokens curtos.
- Coloque poucos claims (sub, tenant, escopos/roles grossos); permissao fina fica no servico.
- Multi-tenant: `tenant_id` no token e filtro obrigatorio em todo acesso a dados.

## Em Spring
```java
@Bean SecurityFilterChain api(HttpSecurity http) throws Exception {
  return http.authorizeHttpRequests(a -> a.anyRequest().authenticated())
             .oauth2ResourceServer(o -> o.jwt(Customizer.withDefaults()))
             .build();
}
```
Autorizacao fina com `@PreAuthorize` chamando um bean de politica do modulo (`@faturaPolicy.podeVer(#id, authentication)`).
