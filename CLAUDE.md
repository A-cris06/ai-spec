# Incidence Platform — Contexto para Claude Code

> Este fichero es la fuente de verdad para Claude Code al trabajar en `incidence-platform`.
> Repositorio de specs: `../ai-spec` (externo al proyecto principal).

## ¿Qué es este proyecto?
Plataforma de gestión de incidencias empresariales compuesta por dos microservicios Spring Boot, un frontend Angular y comunicación asíncrona via Apache Kafka.

## Estructura del repositorio
```
incidence-platform/
├── incidence-service/      Java 17 + Spring Boot 3.5 — API REST principal (puerto 8080)
├── notification-service/   Java 17 + Spring Boot 3.5 — Consumidor Kafka + emails (puerto 8081)
├── incidence-frontend/     Angular 19 + Material — SPA (puerto 4200)
└── docker-compose.yml      Orquesta todos los servicios + Kafka + 2x PostgreSQL
```

## Reglas de desarrollo

### Backend
- El código Java de `incidence-service` se genera a partir de `openapi.yaml` (API-First).
  Nunca edites las interfaces generadas en `target/` — edita siempre `openapi.yaml`.
- Los controladores implementan las interfaces generadas por `openapi-generator-maven-plugin`.
- Usa Flyway para cualquier cambio de esquema en `incidence-service`. Nunca `ddl-auto=create`.
- El `notification-service` usa `ddl-auto=update` — aceptable solo porque no tiene migraciones complejas.
- Kafka topic: `incidencias-eventos`. Productor en `incidence-service`, consumidor en `notification-service`.

### Frontend
- Módulos NgModule con lazy loading (no standalone components).
- `strict: true` en TypeScript. Evita `any`.
- Los modelos TypeScript en `core/models/incidencia.model.ts` deben coincidir exactamente con los DTOs del backend.
- El proxy de desarrollo (`proxy.conf.json`) redirige `/api/**` → `http://localhost:8080`.

## APIs disponibles

### incidence-service (base: `/api/v1`)
- `GET/POST /usuarios` — listar y crear usuarios
- `GET/PUT/DELETE /usuarios/{id}` — operaciones por ID
- `GET/POST /incidencias` — listar y crear incidencias
- `GET /incidencias/buscar?estado=&prioridad=&usuarioId=&page=&size=` — búsqueda paginada
- `GET/PUT/DELETE /incidencias/{id}` — operaciones por ID
- `POST /incidencias/{id}/sugerencia` — sugerencia IA via Copilot CLI

### notification-service (base: `/`)
- `GET /notificaciones` — top 50 más recientes
- `GET /notificaciones/{incidenciaId}` — historial de una incidencia
- `GET /notificaciones/{incidenciaId}/log` — descargar log .txt

## Enums clave
```java
Rol:              ADMIN | SOPORTE | USUARIO
EstadoIncidencia: ABIERTA | EN_PROGRESO | CERRADA
Prioridad:        BAJA | MEDIA | ALTA | CRITICA
```

## Evento Kafka (`incidencias-eventos`)
```json
{ "evento": "INCIDENCIA_CREADA", "incidenciaId": 1, "titulo": "...",
  "estado": "ABIERTA", "prioridad": "CRITICA",
  "usuarioId": 2, "emailUsuario": "user@empresa.com", "timestamp": "..." }
```
Tipos de evento: `INCIDENCIA_CREADA`, `ESTADO_CAMBIADO`, `INCIDENCIA_CERRADA`.

## Cómo levantar el entorno
```bash
docker-compose up -d          # Levanta todo (Kafka, PostgreSQL x2, servicios, frontend)
cd incidence-frontend && npm install && ng serve   # Frontend en desarrollo
```

## Specs detalladas
Para especificaciones completas consulta el repositorio `ai-spec` (hermano de este proyecto):
- `specs/functional/` — casos de uso y reglas de negocio
- `specs/technical/` — arquitectura, contratos de API, BD, Kafka, frontend
- `specs/base-standards.md` — convenciones de código
- `specs/data-model.md` — modelo de dominio completo
