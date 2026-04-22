# Spec Técnica — Esquema de Base de Datos

## {{NombreServicio}} — BD: `{{nombre_bd}}`

### Tabla: `{{nombre_tabla}}`
```sql
CREATE TABLE {{nombre_tabla}} (
    id        BIGSERIAL PRIMARY KEY,
    -- FILL IN: columnas con tipos y restricciones
    campo_a   VARCHAR(255) NOT NULL,
    campo_b   VARCHAR(50)  NOT NULL  -- VALOR_1 | VALOR_2 | VALOR_3
);
-- FILL IN: índices relevantes
CREATE INDEX idx_{{nombre_tabla}}_campo ON {{nombre_tabla}}(campo);
```

<!-- FILL IN: Añadir tantas tablas como tenga el servicio -->

### Migraciones
<!-- FILL IN: Si se usa Flyway u otra herramienta, lista las migraciones -->
| Versión | Descripción |
|---------|-------------|
| V1 | Crear tabla `{{nombre_tabla}}` |

---

## Credenciales de conexión (desarrollo)
| Servicio | Host | Puerto | BD | Usuario | Contraseña |
|----------|------|--------|-----|---------|------------|
| <!-- FILL IN --> | localhost | <!-- puerto --> | <!-- bd --> | <!-- user --> | <!-- pass --> |
