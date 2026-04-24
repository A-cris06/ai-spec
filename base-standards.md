# Estándares Base Globales

> Convenciones que aplican a **todos los proyectos** que usan ai-spec.  
> Cada proyecto puede extender o sobrescribir estas convenciones en su propio `context.md`.

---

## API REST

- Versionado en la URL: `/api/v1/`, `/api/v2/`...
- Recursos en plural y kebab-case: `/usuarios`, `/tipos-incidencia`
- Identificadores de recurso en la ruta: `GET /recursos/{id}`
- Operaciones de búsqueda/filtrado como query params: `GET /recursos?estado=ACTIVO&page=0&size=20`
- Respuestas de error homogéneas en todos los endpoints:
  ```json
  { "status": 400, "mensaje": "descripción del error", "timestamp": "ISO-8601" }
  ```
- No exponer stacktraces en respuestas de error
- Códigos HTTP estándar: 200 OK, 201 Created, 204 No Content, 400 Bad Request, 404 Not Found, 409 Conflict, 503 Service Unavailable

---

## Git

- Ramas: `main` (producción), `develop` (integración), `feature/*`, `fix/*`, `chore/*`
- Commits en inglés o español, consistente dentro del proyecto
- Formato de commit: `tipo: descripción breve` — tipos: `feat`, `fix`, `chore`, `docs`, `refactor`, `test`
- No commitear ficheros de entorno (`.env`, `application-local.properties`, `*.local.*`)
- `CLAUDE.md` y `.github/copilot-instructions.md` van en `.gitignore` — se recrean con `setup.ps1` / `setup.sh`

---

## Base de datos

- Migraciones versionadas (Flyway, Liquibase o equivalente) — nunca `ddl-auto=create` en producción
- Nomenclatura de tablas y columnas en `snake_case`
- Claves foráneas explícitas con nombre descriptivo: `fk_pedido_usuario`
- Índices definidos para columnas usadas frecuentemente en filtros o joins

---

## Testing

- Tests unitarios junto al código que prueban
- Tests de integración separados del ciclo de unit test cuando sea posible
- Sin datos hardcodeados en fixtures — usar factories o builders
- Los tests no deben depender del orden de ejecución

---

## Infraestructura / Docker

- Un `docker-compose.yml` en la raíz cubre el entorno de desarrollo completo
- Variables de entorno con valores por defecto seguros para desarrollo local
- Secrets reales nunca en el repositorio — usar variables de entorno o secret managers
- Servicios con healthchecks definidos para evitar condiciones de carrera al arrancar

---

## Documentación

- `README.md` en la raíz del proyecto con: qué es, cómo levantar el entorno, cómo contribuir
- `context.md` como única fuente de verdad para las IAs (ver [README](README.md))
- Specs detalladas en `specs/functional/` y `specs/technical/` siguiendo las plantillas de `templates/`
- Los comentarios en el código explican el **por qué**, no el **qué**
