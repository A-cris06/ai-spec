# Estándares Base — Incidence Platform

## Convenciones de código

### Backend (Java / Spring Boot)
- Java 17, Spring Boot 3.5.x.
- Arquitectura en capas: `Controller → Service → Repository`.
- Generación de interfaces API desde `openapi.yaml` (API-First). Los controladores implementan las interfaces generadas.
- DTOs separados de entidades JPA. Conversión manual o con MapStruct.
- Lombok para reducir boilerplate (`@Data`, `@Builder`, `@RequiredArgsConstructor`).
- Excepciones manejadas con `@ControllerAdvice` que devuelve `ErrorDTO`.
- Migraciones de BD solo con Flyway (nunca `ddl-auto=create`/`update` en producción).
- Nombres de tablas y columnas en `snake_case`.

### Frontend (Angular / TypeScript)
- Angular 19 con módulos NgModule (no standalone components).
- `strict: true` en TypeScript — sin `any` salvo justificación.
- Reactive Forms para formularios.
- Angular Material para todos los componentes UI.
- Módulos lazy-loaded por dominio (auth, incidencias, usuarios).
- Los servicios se inyectan con `providedIn: 'root'`.
- Modelos TypeScript en `core/models/` que reflejan los DTOs del backend.

### Nombrado
| Contexto | Convención | Ejemplo |
|----------|-----------|---------|
| Clases Java | PascalCase | `IncidenciaService` |
| Métodos Java | camelCase | `crearIncidencia()` |
| Tablas BD | snake_case | `incidencias` |
| Columnas BD | snake_case | `fecha_creacion` |
| Componentes Angular | kebab-case (selector) | `app-lista` |
| Archivos Angular | kebab-case | `lista.component.ts` |
| Interfaces TS | PascalCase | `Incidencia` |

## Gestión de errores
- Backend devuelve siempre `ErrorDTO` con `status`, `mensaje`, `timestamp`.
- Códigos HTTP estándar: 200, 201, 204, 400, 404, 503.
- No se exponen stacktraces al cliente.

## Testing
- Tests unitarios con JUnit 5 + Mockito (backend).
- Tests de integración con `@SpringBootTest` para endpoints críticos.
- Tests Angular con Jasmine + Karma (spec files junto al componente).

## Docker
- Multi-stage build: builder con JDK 17, imagen final con JRE Alpine.
- Variables de entorno para configuración de BD y Kafka.
- `docker-compose.yml` en la raíz del proyecto orquesta todos los servicios.
