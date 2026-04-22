# Spec Funcional — Incidencias

## Propósito
Gestión del ciclo de vida completo de incidencias empresariales: creación, asignación, seguimiento, actualización de estado y resolución.

## Actores
- **ADMIN**: Puede crear, editar, eliminar y asignar cualquier incidencia.
- **SOPORTE**: Puede crear y actualizar incidencias asignadas a él.
- **USUARIO**: Puede crear incidencias y consultar las suyas.

## Estados
```
ABIERTA → EN_PROGRESO → CERRADA
```
- Toda incidencia nueva nace en estado `ABIERTA`.
- El cambio de estado genera un evento Kafka (`ESTADO_CAMBIADO`).
- Al pasar a `CERRADA` se genera el evento `INCIDENCIA_CERRADA`.

## Prioridades
`BAJA | MEDIA | ALTA | CRITICA`

## Casos de uso

### UC-01: Crear incidencia
- **Precondición**: usuario asignado existe en el sistema.
- **Campos requeridos**: `titulo`, `estado`, `prioridad`, `usuarioId`.
- **Campos opcionales**: `descripcion`.
- **Postcondición**: incidencia persistida, evento `INCIDENCIA_CREADA` publicado en Kafka.

### UC-02: Listar incidencias
- Devuelve todas las incidencias del sistema.
- Sin paginación (endpoint `/incidencias`).
- Con paginación y filtros opcionales (endpoint `/incidencias/buscar`):
  - Filtros: `usuarioId`, `estado`, `prioridad`.
  - Paginación: `page`, `size`, `sort`.

### UC-03: Ver detalle de incidencia
- Devuelve la incidencia con su usuario asignado embebido.
- Error 404 si no existe.

### UC-04: Actualizar incidencia
- Permite modificar todos los campos de `IncidenciaCreateDTO`.
- Si cambia el estado → evento `ESTADO_CAMBIADO` en Kafka.
- Error 404 si la incidencia o el usuario asignado no existen.

### UC-05: Eliminar incidencia
- Eliminación física de la incidencia.
- Error 404 si no existe.

### UC-06: Generar sugerencia IA
- Llama a GitHub Copilot CLI con el contexto de la incidencia.
- Persiste el prompt y la respuesta en `sugerencia_ia`.
- Error 503 si Copilot CLI no está disponible.

## Reglas de negocio
- El `email` del usuario asignado debe ser único en el sistema.
- No se puede asignar una incidencia a un usuario inexistente.
- El `titulo` es obligatorio y no puede estar vacío.
