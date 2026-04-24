# {{PROJECT_NAME}} — Contexto IA

> **Fuente de verdad única** para Claude Code y GitHub Copilot.
> Edita solo este fichero — los cambios se propagan automáticamente a ambas IAs.

## ¿Qué es este proyecto?
<!-- FILL IN: Descripción en 2-3 líneas. Propósito, dominio, stack principal. -->

## Estructura del repositorio
```
{{PROJECT_SLUG}}/
├── <!-- FILL IN: servicio o módulo 1 -->  — descripción y puerto
├── <!-- FILL IN: servicio o módulo 2 -->  — descripción y puerto
└── <!-- FILL IN: fichero de orquestación (docker-compose, etc.) -->
```

## Stack técnico
| Componente | Tecnología | Versión | Puerto |
|------------|-----------|---------|--------|
| <!-- FILL IN --> | <!-- FILL IN --> | <!-- FILL IN --> | <!-- FILL IN --> |

## Reglas de desarrollo

### Backend
<!-- FILL IN: Reglas no-negociables para el backend (framework, migraciones, patrones...) -->
- Regla 1
- Regla 2

### Frontend
<!-- FILL IN: Reglas específicas del frontend (framework, convenciones, proxy...) -->
- Regla 1
- Regla 2

## Enums clave (usa siempre estos valores exactos)
```
<!-- FILL IN:
NombreEnum: VALOR_A | VALOR_B | VALOR_C
-->
```

## Mensajería / Eventos (si aplica)
<!-- FILL IN: Topics, payloads, tipos de evento -->
```json
{ "campo": "valor" }
```
Tipos: `TIPO_A`, `TIPO_B`.

## APIs disponibles
```
<!-- FILL IN:
GET/POST       /recurso              → descripción
GET/PUT/DELETE /recurso/{id}        → descripción
-->
```

## Convenciones de código
<!-- FILL IN: Convenciones de naming por capa/tecnología -->
- **Capa X**: convención
- **Capa Y**: convención

## Manejo de errores
<!-- FILL IN: Formato de respuesta de error y códigos HTTP usados -->
- Formato: `ErrorDTO { status, mensaje, timestamp }`
- Códigos: 200, 201, 204, 400, 404, 503

## Testing
<!-- FILL IN: Frameworks y convenciones de testing del proyecto -->
- Backend: framework + convenciones
- Frontend: framework + convenciones

## Cómo levantar el entorno
```bash
# FILL IN: comandos para arrancar el proyecto
```

## Specs detalladas
<!-- FILL IN (opcional): enlace a documentación externa, wiki, Confluence, etc. -->
