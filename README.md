# AI-SPEC

Toolkit para configurar el contexto IA de cualquier proyecto en segundos.  
Un solo fichero (`context.md`) alimenta tanto a **Claude Code** como a **GitHub Copilot** — edítalo una vez y ambas herramientas se actualizan.

**No hace falta clonar este repositorio.**

---

## Cómo usarlo en tu proyecto

### Windows — PowerShell
```powershell
irm "https://raw.githubusercontent.com/A-cris06/ai-spec/main/setup.ps1" | iex
```

### Linux / Mac
```bash
curl -fsSL "https://raw.githubusercontent.com/A-cris06/ai-spec/main/setup.sh" | bash
```

Eso es todo. El script:
1. Descarga `context.md` (plantilla) en la raíz de tu proyecto
2. Crea `CLAUDE.md` y `.github/copilot-instructions.md` como enlaces a ese fichero
3. A partir de ahí, editas `context.md` y las dos IAs lo recogen automáticamente

---

## Después de ejecutar el script

Rellena `context.md` con el contexto de tu proyecto:

```
¿Qué es el proyecto?  Stack técnico?  APIs?  Enums?  Reglas de desarrollo?
```

Cuanto más detallado, mejor responde la IA.

---

## Tras clonar un proyecto que ya usa ai-spec

Los proyectos que usan ai-spec tienen `setup.ps1` / `setup.sh` commiteados.  
Solo tienes que ejecutarlo una vez tras clonar para recrear los enlaces:

```powershell
# Windows
.\setup.ps1

# Linux / Mac
chmod +x setup.sh && ./setup.sh
```

---

## Cómo funciona

```
tu-proyecto/
├── context.md                         ← editas aquí (commiteado en git)
├── CLAUDE.md                ──────────── enlace → context.md
└── .github/
    └── copilot-instructions.md ──────── enlace → context.md
```

`CLAUDE.md` y `copilot-instructions.md` **no se commitean** (están en `.gitignore`).  
Se recrean localmente con `setup.ps1` / `setup.sh` cada vez que alguien clona.

---

## Recursos del repositorio

| Fichero | Descripción |
|---------|-------------|
| [base-standards.md](base-standards.md) | Convenciones globales aplicables a todos los proyectos |
| [templates/context.md](templates/context.md) | Plantilla base para el `context.md` de tu proyecto |
| [templates/specs/](templates/specs/) | Plantillas de specs funcionales y técnicas |

---

## Proyectos que usan ai-spec

| Proyecto | Descripción |
|----------|-------------|
| [incidence-platform](https://github.com/JuanCBM/incidence-platform) | Spring Boot + Angular + Kafka |
