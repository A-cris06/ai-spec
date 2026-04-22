# AI-SPEC — Framework de Especificaciones para IA

Repositorio de especificaciones externo y reutilizable. Contiene templates genéricos y las specs completas de cada proyecto, diseñadas para ser consumidas por **Claude Code** y **GitHub Copilot**.

## Estructura

```
ai-spec/
├── templates/                        ← Templates reutilizables para cualquier proyecto
│   ├── CLAUDE.md
│   ├── .github/copilot-instructions.md
│   └── specs/
│       ├── base-standards.md
│       ├── data-model.md
│       ├── functional/feature.md
│       └── technical/
│           ├── architecture.md
│           ├── api-contracts.md
│           └── database-schema.md
├── projects/                         ← Specs completas por proyecto
│   └── incidence-platform/           ← Ejemplo: proyecto de incidencias
│       ├── CLAUDE.md
│       ├── .github/copilot-instructions.md
│       └── specs/
│           ├── base-standards.md
│           ├── data-model.md
│           ├── functional/
│           └── technical/
├── init.ps1                          ← Script de inicialización (Windows)
├── init.sh                           ← Script de inicialización (Linux/Mac)
└── entregable/
    └── informe-sdd-v4.md
```

---

## Añadir un nuevo proyecto

### Windows
```powershell
.\init.ps1 -ProjectName "nombre-del-proyecto"
```

### Linux / Mac
```bash
chmod +x init.sh
./init.sh "nombre-del-proyecto"
```

Esto genera `projects/nombre-del-proyecto/` con todos los templates listos para rellenar.

---

## Flujo de trabajo para un proyecto nuevo

```
1. Ejecutar init.ps1 / init.sh
         ↓
2. Rellenar specs en projects/<proyecto>/specs/
         ↓
3. Completar CLAUDE.md y copilot-instructions.md
         ↓
4. Copiar al repositorio del proyecto:
   - CLAUDE.md → raíz del proyecto
   - .github/copilot-instructions.md → .github/ del proyecto
         ↓
5. Claude Code y Copilot ya tienen contexto del proyecto
```

---

## Proyectos

| Proyecto | Descripción | Specs |
|----------|-------------|-------|
| [incidence-platform](projects/incidence-platform/) | Plataforma de gestión de incidencias (Spring Boot + Angular + Kafka) | [Ver specs](projects/incidence-platform/specs/) |

---

## Cómo activar las herramientas IA

### Claude Code
```bash
# Copiar CLAUDE.md a la raíz del proyecto
cp projects/<proyecto>/CLAUDE.md ../<proyecto>/CLAUDE.md
```
Claude Code lo carga automáticamente al abrir el proyecto.

### GitHub Copilot
```bash
# Copiar copilot-instructions al proyecto
mkdir -p ../<proyecto>/.github
cp projects/<proyecto>/.github/copilot-instructions.md ../<proyecto>/.github/copilot-instructions.md
```
Copilot lo detecta automáticamente en el repositorio.

---

## Conexión con MCPs (Tarea 5)

Las specs técnicas de cada proyecto pueden actuar como fuente de datos para MCPs:

| Spec | MCP sugerido |
|------|-------------|
| `specs/technical/api-contracts.md` | MCP de API / contratos REST |
| `specs/technical/database-schema.md` | MCP de BD |
| `specs/technical/architecture.md` | MCP de Build / dependencias |
