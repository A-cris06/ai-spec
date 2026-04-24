#!/bin/bash
# setup.sh — Configura el contexto IA en cualquier proyecto
#
# PRIMERA VEZ en un proyecto nuevo (sin clonar ai-spec):
#   curl -fsSL "https://raw.githubusercontent.com/A-cris06/ai-spec/main/setup.sh" | bash
#
# TRAS CLONAR un proyecto que ya usa ai-spec:
#   chmod +x setup.sh && ./setup.sh
#
# Que hace:
#   1. Si no existe context.md → lo descarga desde ai-spec (GitHub)
#   2. Crea CLAUDE.md y .github/copilot-instructions.md como symlinks a context.md
#   3. Editar context.md una vez actualiza ambas herramientas IA automaticamente

set -e

AI_SPEC_TEMPLATE="https://raw.githubusercontent.com/A-cris06/ai-spec/main/templates/context.md"

# Resolver la raiz del proyecto (funciona tanto desde archivo como con curl | bash)
if [ -n "${BASH_SOURCE[0]}" ] && [ "${BASH_SOURCE[0]}" != "$0" ]; then
    ROOT="$(pwd)"  # curl | bash → usar directorio actual
else
    ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
fi

CONTEXT_FILE="$ROOT/context.md"
CLAUDE_DEST="$ROOT/CLAUDE.md"
COPILOT_DEST="$ROOT/.github/copilot-instructions.md"

echo ""
echo "AI-SPEC Setup"
echo "============="

# ── 1. Descargar plantilla si no existe context.md ────────────────────────────
if [ ! -f "$CONTEXT_FILE" ]; then
    echo ""
    echo "Descargando plantilla context.md desde ai-spec..."
    PROJECT_NAME=$(basename "$ROOT")
    PROJECT_SLUG=$(echo "$PROJECT_NAME" | tr '[:upper:]' '[:lower:]' | tr ' ' '-')
    if curl -fsSL "$AI_SPEC_TEMPLATE" | \
        sed -e "s/{{PROJECT_NAME}}/$PROJECT_NAME/g" \
            -e "s/{{PROJECT_SLUG}}/$PROJECT_SLUG/g" \
        > "$CONTEXT_FILE"; then
        echo "  OK — context.md creado"
        echo ""
        echo "  >> Rellena context.md con el contexto de tu proyecto"
        echo "     antes de empezar a usar Claude Code o Copilot."
    else
        echo "Error: no se pudo descargar la plantilla."
        echo "  Descarga manual: $AI_SPEC_TEMPLATE"
        exit 1
    fi
else
    echo ""
    echo "  context.md ya existe — recreando enlaces..."
fi

# ── 2. Preparar directorio .github ───────────────────────────────────────────
mkdir -p "$ROOT/.github"

# ── 3. Crear symlinks ────────────────────────────────────────────────────────
[ -f "$CLAUDE_DEST" ]  && rm -f "$CLAUDE_DEST"
[ -f "$COPILOT_DEST" ] && rm -f "$COPILOT_DEST"

echo ""
echo "Enlazando herramientas IA a context.md:"

ln -s "context.md" "$CLAUDE_DEST"
echo "  [symlink] CLAUDE.md  ->  context.md"

ln -s "../context.md" "$COPILOT_DEST"
echo "  [symlink] .github/copilot-instructions.md  ->  context.md"

echo ""
echo "Listo."
echo "  Edita context.md una vez y Claude Code + Copilot se actualizan solos."
echo ""
