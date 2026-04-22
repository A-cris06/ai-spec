# Spec Técnica — Contratos de API

## Base URL
<!-- FILL IN: URL base de cada servicio/API -->
`/api/v1` (servicio A, puerto XXXX)

---

## {{NombreRecurso}}

| Método | Endpoint | Descripción | Request Body | Response |
|--------|----------|-------------|--------------|----------|
| GET | `/recurso` | Listar | — | `RecursoDTO[]` 200 |
| POST | `/recurso` | Crear | `CrearRecursoDTO` | `RecursoDTO` 201 |
| GET | `/recurso/{id}` | Obtener | — | `RecursoDTO` 200 / 404 |
| PUT | `/recurso/{id}` | Actualizar | `CrearRecursoDTO` | `RecursoDTO` 200 / 404 |
| DELETE | `/recurso/{id}` | Eliminar | — | 204 / 404 |

<!-- FILL IN: Añadir tantas tablas como recursos tenga la API -->

---

## Schemas principales

### RecursoDTO
```json
{
  "id": 1
  // FILL IN: campos del DTO de respuesta
}
```

### CrearRecursoDTO
```json
{
  // FILL IN: campos del DTO de creación/actualización
}
```

### ErrorDTO
```json
{
  "status": 404,
  "mensaje": "Recurso no encontrado",
  "timestamp": "2024-01-01T00:00:00"
}
```
