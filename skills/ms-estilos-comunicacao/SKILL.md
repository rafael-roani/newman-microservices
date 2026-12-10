---
name: ms-estilos-comunicacao
description: "Escolhe o estilo de comunicacao entre modulos/servicos: sincrono bloqueante, assincrono nao bloqueante, request-response, orientado a eventos ou dados comuns. Use sempre que o usuario for ligar dois modulos/servicos, perguntar 'REST ou mensageria?', 'chamo direto ou publico evento?', ou desenhar uma integracao."
---

# Estilos de comunicacao

Base: cap. 4 inteiro (p. 121-155).

## Primeiro: chamada remota nao e chamada local
Ao sair do processo voce ganha latencia, serializacao, falhas parciais e versoes diferentes de interface. Nao desenhe API remota como se fosse metodo local "tagarela" (p. 121-125).

## Matriz de decisao
| Situacao | Estilo | Em Spring |
| --- | --- | --- |
| Preciso da resposta para continuar e o outro lado e rapido | Request-response sincrono | Monolito: API Java do modulo. Servicos: RestClient/OpenFeign + LoadBalancer (Eureka) |
| Preciso de resposta mas o processamento e longo | Request-response assincrono | Comando em fila + resposta em fila/callback; ou 202 Accepted + consulta de status |
| Quero avisar que algo aconteceu; nao sei/nao me importo quem reage | Orientado a eventos | Monolito: eventos Spring Modulith. Servicos: Kafka/RabbitMQ |
| Grande volume de dados para processamento em lote | Dados comuns (arquivo, data lake) | Exportacao para storage/banco de relatorio, com dono definido |

## Cuidados por estilo
- **Sincrono**: cria acoplamento temporal; cadeias longas (A->B->C->D) somam latencia e falhas. Sempre com timeout e circuit breaker (`ms-resiliencia`).
- **Eventos**: o emissor nao sabe quem consome; mais desacoplado, mas o fluxo fica implicito e precisa de tracing/correlacao. Consumidores devem ser idempotentes (`ms-idempotencia`).
- **Dados comuns**: so com um dono claro do dado e formato documentado; nunca vira escrita compartilhada.
- E normal misturar estilos no mesmo sistema; escolha por interacao, nao por sistema.

## Saida
Para cada interacao: origem, destino, estilo, motivo, tecnologia, tratamento de falha.
