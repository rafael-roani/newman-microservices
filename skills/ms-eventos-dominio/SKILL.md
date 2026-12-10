---
name: ms-eventos-dominio
description: "Desenha e implementa eventos de dominio entre modulos/servicos: conteudo do evento (completo x so ID), nomes, versionamento, publicacao confiavel com Spring Modulith e externalizacao para Kafka/RabbitMQ. Use sempre que o usuario criar um evento, listener, topico, fila, ou integrar modulos de forma assincrona."
---

# Eventos de dominio

Base: cap. 4, "Pattern: Event-Driven Communication", "What's in an Event?" (p. 145-154).

## O que colocar no evento
- **So ID** (`PedidoCriado{pedidoId}`): evento pequeno, mas todo consumidor volta para buscar o resto -> mais carga e acoplamento sincrono no emissor.
- **Evento completo** (dados relevantes no momento do fato): consumidores autonomos e o evento vira registro historico. Custo: o conteudo do evento vira contrato publico, e dados sensiveis podem vazar.
Padrao deste projeto: **evento completo com o que os consumidores conhecidos precisam**, sem dados sensiveis desnecessarios (se precisar, envie ID e o consumidor autorizado busca).

## Convencoes
- Nome no passado e no idioma do dominio: `AssinaturaCancelada`.
- `record` imutavel no pacote publico do modulo emissor.
- Campos obrigatorios: `eventId` (UUID), `ocorridoEm` (Instant), ID do agregado, `versao` do schema do evento.
- Evento representa fato; nao e comando disfarcado ("EnviarEmail" e comando).

## Publicacao confiavel
No monolito modular:
```java
@Transactional
public void cancelar(UUID id) {
    var a = repo.findById(id).orElseThrow();
    a.cancelar();
    events.publishEvent(new AssinaturaCancelada(UUID.randomUUID(), Instant.now(), id, a.motivo(), 1));
}
// outro modulo
@ApplicationModuleListener
void on(AssinaturaCancelada e) { ... }   // roda apos commit, em nova transacao
```
Com o registro de publicacao do Spring Modulith (JPA/JDBC), eventos nao concluidos ficam persistidos e podem ser reprocessados.

Ao extrair para servicos: marque o evento com `@Externalized("assinaturas.v1::#{#this.assinaturaId()}")` (topico e chave) e adicione o starter de Kafka ou AMQP do Spring Modulith. O mesmo evento passa a sair para o broker a partir do registro (efeito de outbox transacional).

## Consumidores
- Idempotentes por `eventId` (`ms-idempotencia`).
- Tolerant reader: ignore campos desconhecidos (`ms-evolucao-contratos`).
- Falha repetida -> DLQ/retentativa com limite e alerta.

## Saida
Para cada evento: nome, emissor, consumidores, campos, chave de particionamento, topico/fila, politica de retentativa.
