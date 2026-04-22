# Modelo de Dominio — Incidence Platform

## Entidades principales

### Usuario
Representa a un miembro del equipo que puede ser asignado a incidencias.

| Campo | Tipo | Restricciones |
|-------|------|---------------|
| `id` | Long | PK, auto-generado |
| `nombre` | String | NOT NULL |
| `email` | String | NOT NULL, UNIQUE |
| `rol` | Enum | `ADMIN` \| `SOPORTE` \| `USUARIO` |
| `fechaAlta` | LocalDate | NOT NULL, default = hoy |

### Incidencia
Representa un problema o tarea de soporte empresarial.

| Campo | Tipo | Restricciones |
|-------|------|---------------|
| `id` | Long | PK, auto-generado |
| `titulo` | String | NOT NULL |
| `descripcion` | String | Opcional |
| `estado` | Enum | `ABIERTA` \| `EN_PROGRESO` \| `CERRADA` |
| `prioridad` | Enum | `BAJA` \| `MEDIA` \| `ALTA` \| `CRITICA` |
| `fechaCreacion` | LocalDateTime | NOT NULL, default = now() |
| `fechaActualizacion` | LocalDateTime | NOT NULL, default = now() |
| `usuarioAsignado` | Usuario | FK NOT NULL → usuarios.id |

### SugerenciaIA
Resultado de una consulta a GitHub Copilot CLI para una incidencia.

| Campo | Tipo | Restricciones |
|-------|------|---------------|
| `id` | Long | PK, auto-generado |
| `incidencia` | Incidencia | FK → incidencias.id |
| `promptEjecutado` | String | Texto del prompt enviado |
| `respuesta` | String | Texto de la respuesta de la IA |
| `fechaGeneracion` | LocalDateTime | Cuándo se generó |

### Notificacion *(notification-service)*
Registro de cada evento Kafka procesado.

| Campo | Tipo | Restricciones |
|-------|------|---------------|
| `id` | Long | PK, auto-generado |
| `incidenciaId` | Long | Referencia lógica (no FK) |
| `evento` | String | Tipo de evento Kafka |
| `mensaje` | String (TEXT) | JSON completo del evento |
| `fechaRecepcion` | LocalDateTime | Cuándo se recibió del topic |

### IncidenciaEventoDTO *(mensaje Kafka)*
Payload del topic `incidencias-eventos`.

| Campo | Tipo |
|-------|------|
| `evento` | String |
| `incidenciaId` | Long |
| `titulo` | String |
| `estado` | EstadoIncidencia |
| `prioridad` | Prioridad |
| `usuarioId` | Long |
| `emailUsuario` | String |
| `timestamp` | LocalDateTime |

## Relaciones
```
Usuario 1 ──< Incidencia (usuario_id FK)
Incidencia 1 ──< SugerenciaIA (incidencia_id FK)
Incidencia 1 ──< Notificacion (incidenciaId — referencia lógica, sin FK cross-service)
```

## Enumeraciones
```java
enum Rol              { ADMIN, SOPORTE, USUARIO }
enum EstadoIncidencia { ABIERTA, EN_PROGRESO, CERRADA }
enum Prioridad        { BAJA, MEDIA, ALTA, CRITICA }
```
