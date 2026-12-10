---
name: ms-seguranca
description: "Aplica os principios de seguranca de Newman a modulos e servicos Spring: menor privilegio, defesa em profundidade, automacao, gestao de credenciais e segredos, patching, backups, confianca implicita x zero trust e protecao de dados em transito e em repouso (incluindo LGPD). Use sempre que o usuario lidar com segredos, senhas, chaves, TLS, criptografia, dados pessoais, permissao de banco ou revisao de seguranca."
---

# Seguranca

Base: cap. 11 (p. 431-465): principios (menor privilegio, defesa em profundidade, automacao, seguranca no processo de entrega), as cinco funcoes (identificar, proteger, detectar, responder, recuperar), fundamentos (credenciais, patching, backups, reconstrucao), confianca implicita x zero trust e protecao de dados.

## Principios aplicados
- **Menor privilegio**: usuario de banco por modulo/servico com acesso so ao proprio schema; tokens com escopos minimos; credenciais com validade curta.
- **Defesa em profundidade**: gateway valida token E o servico valida de novo; rede interna nao e considerada segura por si so.
- **Automacao**: scan de dependencias (OWASP Dependency-Check/Dependabot) e de imagem no pipeline; atualizacao automatizada de patches.

## Credenciais e segredos
- Nada de segredo no repositorio, imagem ou `application.yml` versionado. Use variaveis de ambiente injetadas por um cofre (Vault, AWS Secrets Manager etc.) ou Spring Cloud Config com criptografia.
- Rotacao possivel sem redeploy manual; limite o raio de dano (um segredo por servico).
- Escaneie o repositorio por segredos (gitleaks) no CI.

## Zero trust x confianca implicita
E um espectro. Para este SaaS: comece com TLS na borda, autenticacao em todo servico (JWT validado) e redes privadas; mTLS entre servicos quando houver dados sensiveis ou exigencia de cliente.

## Dados
- Em transito: TLS em tudo que sai do host.
- Em repouso: criptografe o que e sensivel, guarde o minimo (nao colete o que nao precisa), separe dados pessoais em modulo/servico com acesso auditado (`ms-fronteiras-alternativas`).
- Backups testados com restauracao periodica; saiba reconstruir o ambiente do zero via IaC.

## Saida
Lista de achados por funcao (identificar/proteger/detectar/responder/recuperar), severidade e correcao concreta no codigo/config.
