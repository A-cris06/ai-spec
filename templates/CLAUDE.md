# {{PROJECT_NAME}} — Contexto para Claude Code

> Generado desde ai-spec/templates/CLAUDE.md
> Repositorio de specs: `../ai-spec/projects/{{PROJECT_SLUG}}/`

## ¿Qué es este proyecto?
<!-- FILL IN: Una oración describiendo el propósito del proyecto -->

## Estructura del repositorio
```
{{PROJECT_SLUG}}/
├── <!-- FILL IN: servicio o módulo 1 --> — descripción y puerto
├── <!-- FILL IN: servicio o módulo 2 --> — descripción y puerto
└── <!-- FILL IN: fichero de orquestación (docker-compose, etc.) -->
```

## Reglas de desarrollo

### Backend
<!-- FILL IN: Reglas específicas del backend (framework, migraciones, patrones, etc.) -->

### Frontend
<!-- FILL IN: Reglas específicas del frontend (framework, convenciones, proxy, etc.) -->

## APIs disponibles
<!-- FILL IN: Lista de endpoints principales con método, ruta y descripción breve -->
```
GET  /api/...
POST /api/...
```

## Modelos / Enums clave
<!-- FILL IN: Enums y constantes que la IA debe conocer para no inventarse valores -->
```
NombreEnum: VALOR_1 | VALOR_2 | VALOR_3
```

## Mensajería / Eventos (si aplica)
<!-- FILL IN: Topics, colas, estructura de eventos, producers/consumers -->

## Cómo levantar el entorno
```bash
# FILL IN: comandos para arrancar el proyecto
```

## Specs detalladas
Consulta `ai-spec/projects/{{PROJECT_SLUG}}/specs/` para especificaciones completas:
- `specs/functional/` — casos de uso y reglas de negocio
- `specs/technical/` — arquitectura, contratos de API, BD, eventos
- `specs/base-standards.md` — convenciones de código
- `specs/data-model.md` — modelo de dominio
