# GitHub Copilot Instructions — Incidence Platform

## Proyecto
Plataforma de gestión de incidencias empresariales. Dos microservicios Spring Boot (Java 17) + frontend Angular 19 + Kafka + PostgreSQL.

## Estructura
- `incidence-service/` — API REST (puerto 8080). Spring Boot 3.5, JPA, Flyway, Kafka producer, openapi-generator.
- `notification-service/` — Kafka consumer (puerto 8081). Spring Boot 3.5, JPA, Spring Mail.
- `incidence-frontend/` — Angular 19 SPA (puerto 4200). Angular Material, Reactive Forms, lazy modules.

## Reglas generales
- API-First: el `incidence-service` genera código desde `openapi.yaml`. Edita siempre el YAML, no los archivos generados en `target/`.
- Migraciones de BD con Flyway en `incidence-service/src/main/resources/db/migration/`. Nomenclatura: `V{n}__{descripcion}.sql`.
- Los controladores implementan la interfaz generada por openapi-generator. No añadas anotaciones de mapeo duplicadas.
- Usa Lombok (`@Data`, `@Builder`, `@RequiredArgsConstructor`) en entidades y DTOs.

## Enums (usa siempre estos valores exactos)
```
Rol:              ADMIN, SOPORTE, USUARIO
EstadoIncidencia: ABIERTA, EN_PROGRESO, CERRADA
Prioridad:        BAJA, MEDIA, ALTA, CRITICA
```

## Kafka
- Topic: `incidencias-eventos`
- Payload: `IncidenciaEventoDTO` con campos: `evento`, `incidenciaId`, `titulo`, `estado`, `prioridad`, `usuarioId`, `emailUsuario`, `timestamp`.
- Eventos: `INCIDENCIA_CREADA`, `ESTADO_CAMBIADO`, `INCIDENCIA_CERRADA`.

## API endpoints clave
```
GET  /api/v1/incidencias                    → lista todas
POST /api/v1/incidencias                    → crea, publica evento Kafka
GET  /api/v1/incidencias/buscar?estado=...  → búsqueda paginada
PUT  /api/v1/incidencias/{id}               → actualiza, publica evento si cambia estado
GET  /api/v1/usuarios                       → lista todos
POST /api/v1/usuarios                       → crea usuario
GET  /notificaciones                        → top 50 notificaciones recientes
GET  /notificaciones/{incidenciaId}         → historial de incidencia
```

## Frontend Angular
- NgModules con lazy loading. No uses standalone components.
- `strict: true` en TypeScript. Sin `any`.
- Modelos en `src/app/core/models/incidencia.model.ts`: `Usuario`, `Incidencia`, `Notificacion`.
- Servicios en `src/app/core/services/`. Inyección con `providedIn: 'root'`.
- Proxy: `/api/**` → `http://localhost:8080` (configurado en `proxy.conf.json`).

## Convenciones de nombre
- Java: clases PascalCase, métodos camelCase, tablas/columnas snake_case.
- TypeScript/Angular: interfaces PascalCase, selectores kebab-case, archivos kebab-case.

## Manejo de errores
- Backend: siempre devolver `ErrorDTO { status, mensaje, timestamp }`.
- No exponer stacktraces. Usar `@ControllerAdvice` global.
- Códigos HTTP: 200 OK, 201 Created, 204 No Content, 400 Bad Request, 404 Not Found, 503 Service Unavailable.

## Testing
- Backend: JUnit 5 + Mockito. Tests de integración con `@SpringBootTest`.
- Frontend: Jasmine + Karma. Archivos `*.spec.ts` junto a cada componente.
