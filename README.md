# AI-SPEC — Incidence Platform

Repositorio de especificaciones externo para el proyecto `incidence-platform`.
Fuente de verdad funcional y técnica para Claude Code y GitHub Copilot.

## Estructura

| Fichero/Carpeta | Propósito |
|-----------------|-----------|
| [`CLAUDE.md`](CLAUDE.md) | Contexto para Claude Code (copiar/enlazar a raíz del proyecto) |
| [`.github/copilot-instructions.md`](.github/copilot-instructions.md) | Instrucciones para GitHub Copilot |
| [`specs/base-standards.md`](specs/base-standards.md) | Convenciones de código del proyecto |
| [`specs/data-model.md`](specs/data-model.md) | Modelo de dominio completo |
| [`specs/functional/`](specs/functional/) | Casos de uso y reglas de negocio |
| [`specs/technical/`](specs/technical/) | Arquitectura, APIs, BD, Kafka, frontend |
| [`openspec/`](openspec/) | Estructura generada por `openspec init` |
| [`entregable/informe-sdd-v4.md`](entregable/informe-sdd-v4.md) | Informe de la Tarea 4 |

## Cómo usar con Claude Code

```bash
# Copiar CLAUDE.md a la raíz del proyecto incidence-platform
cp CLAUDE.md ../incidence-platform/CLAUDE.md

# O crear un symlink (siempre sincronizado)
ln -s $(pwd)/CLAUDE.md ../incidence-platform/CLAUDE.md
```

## Cómo usar con GitHub Copilot

```bash
# Copiar copilot-instructions al proyecto
mkdir -p ../incidence-platform/.github
cp .github/copilot-instructions.md ../incidence-platform/.github/copilot-instructions.md
```

## Relación con la Tarea 5 (MCPs)

Las specs técnicas de este repositorio pueden actuar como fuente de datos para los MCPs:

| Spec | MCP correspondiente |
|------|---------------------|
| `specs/technical/api-contracts.md` | MCP Incidencias |
| `specs/technical/kafka-events.md` | MCP Notificaciones |
| `specs/technical/architecture.md` + `database-schema.md` | MCP Build |
