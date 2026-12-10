---
name: ms-extrair-modulo
description: "Planeja e executa a extracao incremental de um modulo do monolito modular para um microsservico Spring Boot (strangler fig, parallel run, feature toggle, codigo primeiro x dados primeiro). Use sempre que o usuario quiser 'tirar um modulo do monolito', 'virar servico', migrar funcionalidade, ou planejar a primeira extracao."
---

# Extrair um modulo para microsservico

Base: cap. 3, "Splitting the Monolith" (p. 101-120): ter um objetivo, migrar incrementalmente, o monolito raramente e o inimigo, o que separar primeiro, decomposicao por camada (codigo primeiro x dados primeiro) e padroes uteis (strangler fig, parallel run, feature toggle).

## Antes de comecar
- Confirme o objetivo (skill `ms-decidir-microsservicos`). Sem objetivo, pare.
- Escolha o candidato pelo equilibrio entre **facilidade** (poucas dependencias de entrada, dados ja isolados) e **beneficio** (o objetivo). Um modulo facil sem beneficio serve so como primeiro aprendizado; diga isso explicitamente.
- O teste `ApplicationModules.verify()` precisa estar verde para o modulo: sem acesso a `internal` alheio, sem tabela compartilhada.

## Plano em fatias pequenas (cada uma deployavel e reversivel)
1. **Isolar dados no proprio monolito**: schema exclusivo, sem joins cruzados (`ms-decompor-dados`).
2. **Eventos duraveis**: registro de publicacao do Spring Modulith ativo; eventos publicos do modulo definidos e versionados.
3. **Novo servico**: novo projeto Spring Boot com o codigo do modulo; registra no Eureka; banco proprio (copia do schema).
4. **Strangler fig na borda**: rota no Spring Cloud Gateway apontando o caminho do modulo (`/api/notificacoes/**`) para `lb://notificacoes-service`; o resto continua no monolito. Reverter = trocar a rota de volta.
5. **Chamadas internas**: no monolito, a implementacao da API publica do modulo passa a ser um cliente HTTP (RestClient/OpenFeign com load balancer) ou o consumo vira evento externalizado (Kafka/RabbitMQ). Os chamadores nao mudam, porque dependiam da interface.
6. **Feature toggle** para alternar implementacao local x remota durante a transicao.
7. **Parallel run** (opcional, para logica critica): executar local e remoto, comparar resultados, servir o local, ate confiar no novo.
8. **Migrar dados** e cortar a escrita no schema antigo; depois remover o codigo do monolito.

## Ordem codigo x dados
- Codigo primeiro: ganho rapido, mas o risco de dados fica para depois.
- Dados primeiro: resolve o mais dificil cedo (joins, integridade, transacoes). Prefira quando houver duvida se a separacao de dados e viavel.

## Saida esperada
Plano numerado com, para cada passo: mudanca, como validar, como reverter, e o que observar em producao (`ms-observabilidade`).
