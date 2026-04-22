# Spec Técnica — Esquema de Base de Datos

## incidence-service — BD: `incidencias` (PostgreSQL :5432)

### Tabla: `usuarios`
```sql
CREATE TABLE usuarios (
    id        BIGSERIAL PRIMARY KEY,
    nombre    VARCHAR(255) NOT NULL,
    email     VARCHAR(255) NOT NULL UNIQUE,
    rol       VARCHAR(50)  NOT NULL,        -- ADMIN | SOPORTE | USUARIO
    fecha_alta DATE        NOT NULL DEFAULT CURRENT_DATE
);
-- Índices
CREATE INDEX idx_usuarios_email ON usuarios(email);
CREATE INDEX idx_usuarios_rol   ON usuarios(rol);
```

### Tabla: `incidencias`
```sql
CREATE TABLE incidencias (
    id                  BIGSERIAL PRIMARY KEY,
    titulo              VARCHAR(255) NOT NULL,
    descripcion         TEXT,
    estado              VARCHAR(50)  NOT NULL,  -- ABIERTA | EN_PROGRESO | CERRADA
    prioridad           VARCHAR(50)  NOT NULL,  -- BAJA | MEDIA | ALTA | CRITICA
    fecha_creacion      TIMESTAMP    NOT NULL DEFAULT NOW(),
    fecha_actualizacion TIMESTAMP    NOT NULL DEFAULT NOW(),
    usuario_id          BIGINT       NOT NULL,
    CONSTRAINT fk_incidencias_usuario FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
);
-- Índices
CREATE INDEX idx_incidencias_estado   ON incidencias(estado);
CREATE INDEX idx_incidencias_prioridad ON incidencias(prioridad);
CREATE INDEX idx_incidencias_usuario  ON incidencias(usuario_id);
```

### Tabla: `sugerencia_ia`
```sql
CREATE TABLE sugerencia_ia (
    id                BIGSERIAL PRIMARY KEY,
    incidencia_id     BIGINT NOT NULL,
    prompt_ejecutado  TEXT,
    respuesta         TEXT,
    fecha_generacion  TIMESTAMP,
    CONSTRAINT fk_sugerencia_incidencia FOREIGN KEY (incidencia_id) REFERENCES incidencias(id)
);
```

### Migraciones Flyway
| Versión | Descripción |
|---------|-------------|
| V1 | Crear tabla `usuarios` |
| V2 | Crear tabla `incidencias` |
| V3 | Insertar usuarios base del sistema |
| V4 | Insertar incidencias de prueba |
| V5 | Crear tabla `sugerencia_ia` |
| V6 | Insertar usuario Miguel |

---

## notification-service — BD: `notificaciones_db` (PostgreSQL :5433)

### Tabla: `notificaciones` (auto-creada por Hibernate)
```sql
CREATE TABLE notificaciones (
    id               BIGSERIAL PRIMARY KEY,
    incidencia_id    BIGINT,
    evento           VARCHAR(255),
    mensaje          TEXT,              -- JSON completo del evento Kafka
    fecha_recepcion  TIMESTAMP
);
```

### Credenciales de conexión
| Servicio | Host | Puerto | BD | Usuario | Contraseña |
|----------|------|--------|-----|---------|------------|
| incidence-service | localhost / postgres | 5432 | incidencias | incidencias | incidencias |
| notification-service | localhost / postgres-notificaciones | 5433 | notificaciones_db | postgres | postgres |
