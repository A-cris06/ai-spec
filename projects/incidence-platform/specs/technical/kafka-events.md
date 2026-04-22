# Spec Técnica — Eventos Kafka

## Configuración
| Parámetro | Valor |
|-----------|-------|
| Bootstrap servers | `localhost:9092` (dev) / `kafka:29092` (Docker) |
| Topic | `incidencias-eventos` |
| Consumer group | `notification-group` |
| Auto offset reset | `earliest` |
| Key serializer | `StringSerializer` |
| Value serializer | `JsonSerializer` |
| Value deserializer | `StringDeserializer` (notification-service deserializa manualmente) |

## Estructura del evento: `IncidenciaEventoDTO`
```json
{
  "evento":        "INCIDENCIA_CREADA",
  "incidenciaId":  1,
  "titulo":        "Servidor caído en producción",
  "estado":        "ABIERTA",
  "prioridad":     "CRITICA",
  "usuarioId":     2,
  "emailUsuario":  "carlos@empresa.com",
  "timestamp":     "2024-04-22T14:00:00"
}
```

## Tipos de evento
| Evento | Cuándo se publica | Email enviado |
|--------|-------------------|---------------|
| `INCIDENCIA_CREADA` | `POST /incidencias` | Confirmación al asignado |
| `ESTADO_CAMBIADO` | `PUT /incidencias/{id}` (si cambia estado o prioridad) | Actualización al asignado |
| `INCIDENCIA_CERRADA` | `PUT /incidencias/{id}` cuando `estado = CERRADA` | Resolución al asignado |

## Productor (`incidence-service`)
- Clase: `IncidenciaKafkaProducer`
- Topic: `incidencias-eventos`
- Clave del mensaje: `String.valueOf(incidenciaId)`
- Se invoca desde el servicio de negocio tras cada operación de escritura.

## Consumidor (`notification-service`)
- Clase: `IncidenciaEventoConsumer`
- Anotación: `@KafkaListener(topics = "incidencias-eventos", groupId = "notification-group")`
- Flujo:
  1. Recibe `String` JSON del topic.
  2. Deserializa a `IncidenciaEventoDTO` con ObjectMapper.
  3. Llama a `NotificacionService.procesarEvento()`.
  4. Persiste `Notificacion` en BD.
  5. Envía email via `EmailService`.

## Plantillas de email por evento
| Evento | Asunto | Contenido |
|--------|--------|-----------|
| `INCIDENCIA_CREADA` | `Incidencia recibida: {titulo}` | Confirmación con título, descripción, prioridad, estado |
| `ESTADO_CAMBIADO` | `Actualización en tu incidencia: {titulo}` | Notificación del nuevo estado |
| `INCIDENCIA_CERRADA` | `Incidencia resuelta: {titulo}` | Notificación de resolución |

## Configuración SMTP (desarrollo)
- Servidor: `sandbox.smtp.mailtrap.io:2525`
- From: `noreply@incidence-platform.com`
