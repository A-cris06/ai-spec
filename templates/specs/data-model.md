# Modelo de Dominio — {{PROJECT_NAME}}

## Entidades principales

### {{EntidadA}}
<!-- FILL IN: Descripción de la entidad -->

| Campo | Tipo | Restricciones |
|-------|------|---------------|
| `id` | Long | PK, auto-generado |
| <!-- FILL IN: campo --> | <!-- tipo --> | <!-- restricciones --> |

### {{EntidadB}}
<!-- FILL IN: Descripción de la entidad -->

| Campo | Tipo | Restricciones |
|-------|------|---------------|
| `id` | Long | PK, auto-generado |
| <!-- FILL IN: campo --> | <!-- tipo --> | <!-- restricciones --> |

## Relaciones
```
<!-- FILL IN: diagrama de relaciones entre entidades -->
EntidadA 1 ──< EntidadB (campo_fk)
```

## Enumeraciones
```
<!-- FILL IN: enums del dominio con sus valores -->
NombreEnum: VALOR_1 | VALOR_2 | VALOR_3
```

## Eventos / Mensajes (si aplica)
<!-- FILL IN: estructura de mensajes entre servicios -->
