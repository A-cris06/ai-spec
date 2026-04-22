# Informe Tarea 4 — SPEC-Driven Development con AI-SPEC externo, OpenSpec y generación de specs para IA

## 1. Enfoque SPEC-Driven Development (SDD)

### ¿Qué problema resuelve?
SDD nace como respuesta al "vibe coding": el uso de prompts informales para que la IA genere código sin estructura previa. Este enfoque produce resultados inconsistentes, código difícil de mantener y pérdida de contexto entre sesiones.

SDD propone que **las especificaciones sean el artefacto principal** del desarrollo, no el código. El código es una consecuencia de la spec, no al revés.

### Flujo spec-first vs. code-first vs. prompt-first

| Enfoque | Punto de partida | Resultado | Riesgo principal |
|---------|-----------------|-----------|-----------------|
| **Prompt-first** (vibe coding) | Prompt informal en lenguaje natural | Código inconsistente, difícil de mantener | Pérdida de contexto, alucinaciones de la IA |
| **Code-first** | Prototipo o exploración rápida | Spec emerge del código (si llega a escribirse) | Sin guía previa; specs incompletas o inexistentes |
| **Spec-first (SDD)** | Especificación detallada y versionada | Código predecible y consistente con la spec | Overhead inicial de redacción |

### Principios clave de SDD
1. **La spec es la fuente de verdad**: el código implementa lo que dice la spec.
2. **Separación funcional/técnica**: specs de negocio separadas de specs técnicas.
3. **Versionado como código**: las specs viven en git, evolucionan con el proyecto.
4. **Consumibles por IA**: escritas con el nivel de detalle justo para eliminar ambigüedad.
5. **Externas al proyecto**: el repositorio `AI-SPEC` es independiente del código fuente.

### ¿Cuándo usar SDD?
- Tareas que abarcan múltiples sesiones de trabajo con IA.
- Cuando intervienen varios servicios o equipos.
- Cuando los errores de implementación son costosos de revertir.
- Para onboarding: nuevos desarrolladores (o modelos IA) pueden tomar contexto desde las specs.

---

## 2. Estructura propuesta del repositorio `AI-SPEC`

El repositorio `ai-spec` vive en `../ai-spec` (hermano de `incidence-platform`).

```
ai-spec/
├── CLAUDE.md                          ← Contexto para Claude Code
├── .github/
│   └── copilot-instructions.md        ← Instrucciones para GitHub Copilot
├── specs/
│   ├── base-standards.md              ← Convenciones y estándares de código
│   ├── data-model.md                  ← Modelo de dominio completo
│   ├── functional/
│   │   ├── incidencias.md             ← Casos de uso + reglas de negocio
│   │   ├── usuarios.md
│   │   └── notificaciones.md
│   └── technical/
│       ├── architecture.md            ← Diagrama y componentes del sistema
│       ├── api-contracts.md           ← Contratos REST + schemas JSON
│       ├── database-schema.md         ← DDL completo + migraciones
│       ├── kafka-events.md            ← Topics, payloads, producers/consumers
│       └── frontend.md                ← Módulos, rutas, modelos TS, servicios
├── openspec/                          ← Generado por `openspec init`
│   ├── specs/                         ← Specs en formato OpenSpec
│   └── changes/                       ← Propuestas de cambio activas
└── entregable/
    └── informe-sdd-v4.md              ← Este documento
```

### Principio de separación
- **`specs/functional/`**: orientadas al negocio. Qué hace el sistema, para quién, bajo qué reglas.
- **`specs/technical/`**: orientadas a la implementación. Cómo está construido, qué tecnologías usa, qué contratos expone.
- **`CLAUDE.md` y `copilot-instructions.md`**: adaptaciones de las specs para cada herramienta IA.

---

## 3. Resultado del uso de `openspec init`

### Instalación
```bash
npm install -g @fission-ai/openspec@latest
cd incidence-platform
openspec init
```

### Archivos generados
```
incidence-platform/
├── openspec/
│   ├── specs/           ← Directorio para specs de capacidades (inicialmente vacío)
│   └── changes/
│       └── archive/     ← Cambios completados archivados
└── .claude/
    ├── commands/opsx/   ← Slash commands de Claude Code
    │   ├── propose.md   ← /opsx:propose — crear propuesta de cambio
    │   ├── apply.md     ← /opsx:apply — implementar cambio
    │   ├── archive.md   ← /opsx:archive — archivar cambio completado
    │   └── explore.md   ← /opsx:explore — explorar el proyecto
    └── skills/
        ├── openspec-propose
        ├── openspec-apply-change
        ├── openspec-archive-change
        └── openspec-explore
```

### Qué genera OpenSpec
OpenSpec genera principalmente **scaffolding de proceso** y **comandos para Claude Code**:
- El directorio `openspec/specs/` se rellena progresivamente con specs por capacidad (`/opsx:propose`).
- El directorio `openspec/changes/` almacena propuestas de cambio activas con `proposal.md`, `design.md` y `tasks.md`.
- Los comandos `/opsx:*` permiten a Claude Code trabajar con el workflow SDD directamente desde el chat.

### Adaptación al proyecto existente
OpenSpec está diseñado para proyectos en marcha ("brownfield"). Genera la estructura vacía y es responsabilidad del equipo rellenar las specs con el contexto del proyecto. En este caso, hemos creado las specs manualmente en `ai-spec/specs/` con contenido real extraído del código.

---

## 4. Specs orientadas a Claude Code

### Fichero: `CLAUDE.md`
Claude Code carga automáticamente el fichero `CLAUDE.md` del directorio raíz del proyecto como contexto permanente. Para que sea efectivo:

**Estructura recomendada:**
1. Descripción del proyecto (una oración).
2. Estructura del repositorio con propósito de cada componente.
3. Reglas de desarrollo específicas del proyecto.
4. Endpoints de API disponibles (para evitar alucinaciones).
5. Enums y constantes clave.
6. Instrucciones de arranque del entorno.
7. Referencia a specs detalladas en `ai-spec/`.

**Uso en la práctica:**
- Claude Code lee `CLAUDE.md` al inicio de cada sesión.
- Con este contexto, responde correctamente a preguntas como "¿qué endpoint debo llamar para buscar incidencias por estado?" sin explorar el código.
- Evita proponer cambios que contradigan la arquitectura (ej. no sugiere añadir una FK entre servicios).

### Cómo referenciar las specs desde el proyecto
Copiar o enlazar simbólicamente `CLAUDE.md` desde `ai-spec/` a la raíz del proyecto:
```bash
# Opción 1: copia directa (actualizar manualmente)
cp ../ai-spec/CLAUDE.md ./CLAUDE.md

# Opción 2: symlink (siempre sincronizado)
ln -s ../ai-spec/CLAUDE.md CLAUDE.md
```

---

## 5. Specs orientadas a GitHub Copilot

### Fichero: `.github/copilot-instructions.md`
GitHub Copilot lee automáticamente `.github/copilot-instructions.md` del repositorio como contexto de proyecto.

**Diferencias respecto a `CLAUDE.md`:**
| Aspecto | CLAUDE.md | copilot-instructions.md |
|---------|-----------|------------------------|
| Formato ideal | Markdown estructurado con secciones | Markdown con listas y código |
| Longitud | Puede ser extenso | Más conciso (Copilot lo usa como inline context) |
| Nivel de detalle | Arquitectura + reglas + API | Reglas de código + enums + convenciones |
| Sesiones | Cargado al inicio de sesión | Consultado en cada sugerencia inline |

**Uso en la práctica:**
Copiar o enlazar desde `ai-spec/`:
```bash
mkdir -p .github
cp ../ai-spec/.github/copilot-instructions.md .github/copilot-instructions.md
```

---

## 6. Evidencias de uso (a completar por el equipo)

> Esta sección debe rellenarse con capturas o transcripciones de sesiones reales.

### Claude Code
- [ ] Pregunta: "¿Qué endpoints expone el incidence-service?"
  - Respuesta esperada: lista de endpoints de `specs/technical/api-contracts.md`.
- [ ] Pregunta: "¿Cómo debo crear una migración Flyway nueva?"
  - Respuesta esperada: instrucción de `specs/base-standards.md`.
- [ ] Generación de código: "Crea el endpoint `GET /incidencias/{id}/sugerencias` siguiendo las convenciones del proyecto."

### GitHub Copilot
- [ ] Autocompletado al escribir `@KafkaListener` — sugiere el topic correcto `incidencias-eventos`.
- [ ] Autocompletado al crear un `IncidenciaCreateDTO` — sugiere los campos correctos con los enums.
- [ ] Sugerencia de test para un nuevo servicio siguiendo los patrones de JUnit 5 + Mockito del proyecto.

---

## 7. Limitaciones y problemas detectados

### OpenSpec
- **No analiza el proyecto existente**: `openspec init` genera estructura vacía. No lee el código, ni el `openapi.yaml`, ni el `pom.xml`. El contenido debe crearse manualmente.
- **Enfocado en Claude Code**: los comandos `/opsx:*` solo funcionan con Claude Code CLI. No hay integración nativa con GitHub Copilot.
- **Specs de capacidad vs. specs técnicas**: OpenSpec trabaja con "capacidades" (features), no con contratos de API ni modelos de BD. Necesita complementarse con specs técnicas escritas manualmente.

### CLAUDE.md
- **Mantenimiento manual**: hay que actualizar `CLAUDE.md` cuando cambia la API o la arquitectura.
- **Sin validación automática**: no hay mecanismo que verifique que `CLAUDE.md` refleja el estado actual del código.

### copilot-instructions.md
- **Contexto limitado**: Copilot usa las instrucciones para sugerencias inline, no como contexto conversacional profundo. Es menos efectivo para preguntas arquitectónicas complejas.
- **Versionado separado**: si las instrucciones están en `ai-spec/` y el proyecto en `incidence-platform/`, hay que recordar sincronizarlas.

---

## 8. Recomendaciones de adopción

1. **Empezar con `CLAUDE.md`**: es el cambio de mayor impacto con menor esfuerzo. Un `CLAUDE.md` bien escrito mejora inmediatamente la calidad de las respuestas de Claude Code.

2. **Usar `ai-spec` como punto de entrada**: antes de pedir código a cualquier IA, referenciar la spec funcional relevante: "Siguiendo la spec `specs/functional/incidencias.md`, implementa UC-04".

3. **Actualizar specs antes de implementar**: cuando hay un cambio de requisitos, actualizar primero la spec correspondiente y luego pedir a la IA que implemente. Nunca al revés.

4. **OpenSpec para cambios nuevos**: usar `/opsx:propose` para cualquier feature nueva. Genera automáticamente `proposal.md`, `design.md` y `tasks.md`, que sirven como contexto para la sesión de implementación.

5. **Conectar con v5 (MCPs)**: las specs en `ai-spec/` pueden ser la fuente de datos de los MCPs del compañero:
   - `specs/technical/api-contracts.md` → MCP Incidencias
   - `specs/technical/kafka-events.md` → MCP Notificaciones
   - `specs/technical/architecture.md` → MCP Build
   Esto convierte las specs estáticas en contexto dinámico servido a Claude Desktop.

6. **Patrón de referencia en el proyecto**: añadir en el `README.md` del proyecto una sección que indique dónde está `ai-spec` y cómo sincronizar `CLAUDE.md` y `copilot-instructions.md`.
