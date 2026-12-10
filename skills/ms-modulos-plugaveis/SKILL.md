---
name: ms-modulos-plugaveis
description: "Projeta modulos genericos reutilizaveis (usuarios/identidade, seguranca, notificacoes) e modulos de nicho plugaveis que se comunicam entre si, com pontos de extensao em Spring, sem cair em framework interno inchado. Use sempre que o usuario falar em modulo generico, plugin, modulo de nicho, ativar/desativar modulo por cliente, ou reaproveitar modulos entre produtos."
---

# Modulos genericos + modulos de nicho plugaveis

Base: cap. 15, "Pluggable, Modular Microservices" (p. 627-631) e cap. 5, "DRY and the Perils of Code Reuse" (p. 198-201). Newman descreve o caso de um servico central com variacoes por pais e alerta que frameworks internos tendem a inchar e travar quem os usa; ele so recomenda isso depois de esgotar alternativas mais simples (dividir responsabilidades ou mudar o dono).

## Desenho recomendado para este SaaS
1. **Modulos genericos sao produtos internos com contrato**: `identidade`, `seguranca`, `notificacoes` expõem API e eventos estaveis e nao conhecem nenhum modulo de nicho.
2. **Dependencia sempre aponta do nicho para o generico**, nunca o contrario. O generico avisa o mundo por eventos (`UsuarioCriado`), o nicho reage.
3. **Pontos de extensao explicitos** quando o generico precisa de comportamento do nicho:
   ```java
   // no modulo notificacoes (API publica)
   public interface CanalNotificacao { String tipo(); void enviar(Mensagem m); }
   // no modulo de nicho
   @Component class CanalWhatsappNicho implements CanalNotificacao { ... }
   ```
   O generico injeta `List<CanalNotificacao>`. Nada de `if (nicho == X)` no generico.
4. **Plugar/desplugar**: cada modulo de nicho atras de `@ConditionalOnProperty(prefix="modulos", name="<nicho>.ativo")` ou de um feature toggle por tenant. Desligado = beans nao sobem, rotas nao existem.
5. **Comunicacao entre nichos**: so por eventos publicos ou API publica; um nicho nunca depende do `internal` de outro. Se dois nichos conversam demais, talvez sejam o mesmo contexto.
6. **Evite a "lib de commons" gorda**: utilitarios tecnicos (logging, tracing, erros padrao) podem ser lib; modelo de dominio compartilhado nao.

## Quando extrair para servicos
Um modulo generico (ex.: notificacoes) e um bom primeiro candidato: pouca dependencia de entrada, interface clara, eventos ja existem. Os nichos seguem quando tiverem objetivo proprio (ver `ms-decidir-microsservicos`).

## Riscos a vigiar
- Generico acumulando regra de nicho -> mova a regra para o nicho via ponto de extensao.
- Versao do "framework" generico travando nichos -> mantenha contratos retrocompativeis (`ms-evolucao-contratos`).
- Muitos pedidos de mudanca no generico vindos de todos os nichos -> sinal de responsabilidade mal dividida.
