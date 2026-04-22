# Spec Técnica — Arquitectura del Sistema

## Visión general
Plataforma de gestión de incidencias basada en microservicios con comunicación asíncrona mediante Apache Kafka.

## Componentes

| Componente | Tecnología | Puerto | Responsabilidad |
|------------|-----------|--------|-----------------|
| `incidence-service` | Spring Boot 3.5 / Java 17 | 8080 | API REST principal, productor Kafka |
| `notification-service` | Spring Boot 3.5 / Java 17 | 8081 | Consumidor Kafka, emails, historial |
| `incidence-frontend` | Angular 19 / Material | 4200 | SPA de gestión |
| `PostgreSQL (incidencias)` | PostgreSQL 16 | 5432 | BD del incidence-service |
| `PostgreSQL (notificaciones)` | PostgreSQL 16 | 5433 | BD del notification-service |
| `Kafka` | Confluent 7.6.0 | 9092 | Message broker |
| `Zookeeper` | Confluent 7.6.0 | 2181 | Coordinación Kafka |

## Diagrama de flujo
```
[Angular SPA :4200]
       │ HTTP (proxy → /api/v1)
       ▼
[incidence-service :8080]
       │ REST
       ├──────────────────── PostgreSQL (incidencias) :5432
       │ Kafka produce
       ▼
[Apache Kafka :9092]
       │ Kafka consume
       ▼
[notification-service :8081]
       ├──────────────────── PostgreSQL (notificaciones) :5433
       └──────────────────── SMTP (Mailtrap)
```

## Patrones aplicados
- **API-First**: `incidence-service` genera código Java a partir de `openapi.yaml` (openapi-generator-maven-plugin).
- **Event-Driven**: cambios en incidencias se propagan via Kafka, desacoplando el servicio de notificaciones.
- **Microservicios independientes**: cada servicio tiene su propia BD, sin acceso directo entre BDs.
- **Multi-stage Docker builds**: imagen final mínima con JRE (eclipse-temurin:17-jre-alpine).

## Gestión de esquema de BD
- `incidence-service` usa **Flyway** para migraciones versionadas (`V1__` a `V6__`).
- `notification-service` usa `spring.jpa.hibernate.ddl-auto=update` (auto-crea tablas).

## Comunicación frontend ↔ backend
- Angular usa un proxy (`proxy.conf.json`) que redirige `/api/**` → `http://localhost:8080`.
- No hay autenticación JWT; la sesión se guarda en `sessionStorage` del navegador.
