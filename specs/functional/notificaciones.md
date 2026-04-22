# Spec Funcional — Notificaciones

## Propósito
Procesamiento asíncrono de eventos de incidencias: persistencia del historial de eventos y envío de notificaciones por email al usuario asignado.

## Flujo general
```
incidence-service → Kafka (incidencias-eventos) → notification-service → BD + Email
```

## Eventos procesados
| Evento | Descripción | Email enviado |
|--------|-------------|---------------|
| `INCIDENCIA_CREADA` | Nueva incidencia registrada | Sí — confirmación al asignado |
| `ESTADO_CAMBIADO` | Estado o prioridad actualizado | Sí — actualización al asignado |
| `INCIDENCIA_CERRADA` | Incidencia resuelta | Sí — resolución al asignado |

## Casos de uso

### UC-01: Procesar evento Kafka
- Consumir mensaje del topic `incidencias-eventos`.
- Deserializar a `IncidenciaEventoDTO`.
- Persistir en tabla `notificaciones`.
- Enviar email al `emailUsuario` del evento.

### UC-02: Listar actividad reciente
- Devuelve las 50 notificaciones más recientes del sistema.
- Ordenadas por `fechaRecepcion` descendente.
- Usada por el feed de actividad del frontend.

### UC-03: Historial de incidencia
- Devuelve todas las notificaciones asociadas a una `incidenciaId`.
- Sin límite de resultados.

### UC-04: Descargar log de incidencia
- Devuelve el historial como fichero `.txt` descargable.
- Formato: `[fecha] EVENTO — mensaje`.

## Reglas de negocio
- Cada evento Kafka genera exactamente una entrada en `notificaciones`.
- El campo `mensaje` almacena el JSON completo del evento (para auditoría).
- Los emails usan plantillas diferentes según el tipo de evento.
- El email del destinatario se extrae del campo `emailUsuario` del evento Kafka (no de la BD local).
