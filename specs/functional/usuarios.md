# Spec Funcional — Usuarios

## Propósito
Gestión de usuarios del sistema que pueden ser asignados a incidencias y recibir notificaciones por email.

## Roles
| Rol | Descripción |
|-----|-------------|
| `ADMIN` | Acceso total: gestión de usuarios e incidencias |
| `SOPORTE` | Gestión de incidencias asignadas |
| `USUARIO` | Creación y consulta de sus propias incidencias |

## Casos de uso

### UC-01: Listar usuarios
- Devuelve todos los usuarios del sistema.
- Sin paginación.

### UC-02: Crear usuario
- **Campos requeridos**: `nombre`, `email`, `rol`.
- `fechaAlta` se asigna automáticamente a la fecha actual.
- `email` debe ser único — error 400 si ya existe.

### UC-03: Obtener usuario por ID
- Devuelve el usuario con todos sus campos.
- Error 404 si no existe.

### UC-04: Actualizar usuario
- Permite modificar `nombre`, `email` y `rol`.
- Restricción de unicidad de `email` se mantiene.
- Error 404 si no existe.

### UC-05: Eliminar usuario
- Eliminación física.
- Error 404 si no existe.
- Restricción: no se puede eliminar un usuario con incidencias asignadas (FK constraint).

## Reglas de negocio
- El `email` es único a nivel de sistema.
- El `rol` solo acepta los valores: `ADMIN`, `SOPORTE`, `USUARIO`.
- La `fechaAlta` no es editable por el cliente (se asigna en backend).
