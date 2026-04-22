# Spec Técnica — Contratos de API

## Base URL
`/api/v1` (incidence-service, puerto 8080)
`/` (notification-service, puerto 8081)

---

## incidence-service — Usuarios

| Método | Endpoint | Descripción | Request Body | Response |
|--------|----------|-------------|--------------|----------|
| GET | `/usuarios` | Listar todos | — | `UsuarioDTO[]` 200 |
| POST | `/usuarios` | Crear usuario | `UsuarioCreateDTO` | `UsuarioDTO` 201 / `ErrorDTO` 400 |
| GET | `/usuarios/{id}` | Obtener por ID | — | `UsuarioDTO` 200 / `ErrorDTO` 404 |
| PUT | `/usuarios/{id}` | Actualizar | `UsuarioCreateDTO` | `UsuarioDTO` 200 / `ErrorDTO` 404 |
| DELETE | `/usuarios/{id}` | Eliminar | — | 204 / `ErrorDTO` 404 |

## incidence-service — Incidencias

| Método | Endpoint | Descripción | Request Body | Response |
|--------|----------|-------------|--------------|----------|
| GET | `/incidencias` | Listar todas | — | `IncidenciaDTO[]` 200 |
| POST | `/incidencias` | Crear | `IncidenciaCreateDTO` | `IncidenciaDTO` 201 / `ErrorDTO` 400,404 |
| GET | `/incidencias/buscar` | Buscar con filtros | query params | `PageIncidenciaDTO` 200 |
| GET | `/incidencias/{id}` | Obtener por ID | — | `IncidenciaDTO` 200 / `ErrorDTO` 404 |
| PUT | `/incidencias/{id}` | Actualizar | `IncidenciaCreateDTO` | `IncidenciaDTO` 200 / `ErrorDTO` 404 |
| DELETE | `/incidencias/{id}` | Eliminar | — | 204 / `ErrorDTO` 404 |
| POST | `/incidencias/{id}/sugerencia` | Generar sugerencia IA | — | `SugerenciaIADTO` 201 / `ErrorDTO` 404,503 |

### Parámetros de búsqueda (`/incidencias/buscar`)
| Parámetro | Tipo | Requerido | Descripción |
|-----------|------|-----------|-------------|
| `usuarioId` | Long | No | Filtrar por usuario asignado |
| `estado` | EstadoIncidencia | No | `ABIERTA`, `EN_PROGRESO`, `CERRADA` |
| `prioridad` | Prioridad | No | `BAJA`, `MEDIA`, `ALTA`, `CRITICA` |
| `page` | int | No | Página (default 0) |
| `size` | int | No | Tamaño (default 20) |
| `sort` | String | No | Ej: `fechaCreacion,desc` |

## notification-service — Notificaciones

| Método | Endpoint | Descripción | Response |
|--------|----------|-------------|----------|
| GET | `/notificaciones` | Top 50 más recientes | `NotificacionDTO[]` 200 |
| GET | `/notificaciones/{incidenciaId}` | Historial de incidencia | `NotificacionDTO[]` 200 |
| GET | `/notificaciones/{incidenciaId}/log` | Descargar log .txt | `text/plain` attachment |

---

## Schemas principales

### UsuarioDTO
```json
{
  "id": 1,
  "nombre": "Ana García",
  "email": "ana@empresa.com",
  "rol": "ADMIN",
  "fechaAlta": "2024-01-15"
}
```

### UsuarioCreateDTO
```json
{
  "nombre": "Ana García",
  "email": "ana@empresa.com",
  "rol": "ADMIN"
}
```

### IncidenciaDTO
```json
{
  "id": 1,
  "titulo": "Servidor caído en producción",
  "descripcion": "El servidor principal no responde desde las 14:00",
  "estado": "ABIERTA",
  "prioridad": "CRITICA",
  "fechaCreacion": "2024-04-22T14:00:00",
  "fechaActualizacion": "2024-04-22T14:05:00",
  "usuarioAsignado": { "id": 2, "nombre": "Carlos López", "email": "carlos@empresa.com", "rol": "SOPORTE", "fechaAlta": "2024-01-10" }
}
```

### IncidenciaCreateDTO
```json
{
  "titulo": "Servidor caído en producción",
  "descripcion": "El servidor principal no responde",
  "estado": "ABIERTA",
  "prioridad": "CRITICA",
  "usuarioId": 2
}
```

### ErrorDTO
```json
{
  "status": 404,
  "mensaje": "Incidencia no encontrada con id: 99",
  "timestamp": "2024-04-22T14:00:00"
}
```
