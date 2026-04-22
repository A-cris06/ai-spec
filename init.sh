#!/bin/bash
# init.sh — Inicializa la estructura AI-SPEC para un nuevo proyecto
# Uso: ./init.sh "mi-proyecto"

set -e

if [ -z "$1" ]; then
    echo "Uso: ./init.sh <nombre-proyecto>"
    exit 1
fi

PROJECT_NAME="$1"
PROJECT_SLUG=$(echo "$PROJECT_NAME" | tr '[:upper:]' '[:lower:]' | tr ' ' '-')
TARGET_DIR="projects/$PROJECT_SLUG"
TEMPLATE_DIR="templates"

if [ -d "$TARGET_DIR" ]; then
    echo "Error: ya existe un proyecto '$PROJECT_SLUG' en $TARGET_DIR"
    exit 1
fi

echo "Creando estructura AI-SPEC para: $PROJECT_NAME"

# Crear directorios
mkdir -p "$TARGET_DIR/specs/functional"
mkdir -p "$TARGET_DIR/specs/technical"
mkdir -p "$TARGET_DIR/.github"
mkdir -p "$TARGET_DIR/openspec/specs"
mkdir -p "$TARGET_DIR/openspec/changes/archive"

# Función para copiar y reemplazar placeholders
copy_template() {
    local src="$1"
    local dst="$2"
    sed -e "s/{{PROJECT_NAME}}/$PROJECT_NAME/g" \
        -e "s/{{PROJECT_SLUG}}/$PROJECT_SLUG/g" \
        "$src" > "$dst"
}

# Copiar templates
copy_template "$TEMPLATE_DIR/CLAUDE.md"                              "$TARGET_DIR/CLAUDE.md"
copy_template "$TEMPLATE_DIR/.github/copilot-instructions.md"        "$TARGET_DIR/.github/copilot-instructions.md"
copy_template "$TEMPLATE_DIR/specs/base-standards.md"                "$TARGET_DIR/specs/base-standards.md"
copy_template "$TEMPLATE_DIR/specs/data-model.md"                    "$TARGET_DIR/specs/data-model.md"
copy_template "$TEMPLATE_DIR/specs/functional/feature.md"            "$TARGET_DIR/specs/functional/feature.md"
copy_template "$TEMPLATE_DIR/specs/technical/architecture.md"        "$TARGET_DIR/specs/technical/architecture.md"
copy_template "$TEMPLATE_DIR/specs/technical/api-contracts.md"       "$TARGET_DIR/specs/technical/api-contracts.md"
copy_template "$TEMPLATE_DIR/specs/technical/database-schema.md"     "$TARGET_DIR/specs/technical/database-schema.md"

echo ""
echo "Estructura creada en: $TARGET_DIR"
echo ""
echo "Próximos pasos:"
echo "  1. Rellena los ficheros en $TARGET_DIR/specs/"
echo "  2. Completa $TARGET_DIR/CLAUDE.md y $TARGET_DIR/.github/copilot-instructions.md"
echo "  3. Copia al proyecto:"
echo "     cp $TARGET_DIR/CLAUDE.md ../$PROJECT_SLUG/CLAUDE.md"
echo "     cp $TARGET_DIR/.github/copilot-instructions.md ../$PROJECT_SLUG/.github/copilot-instructions.md"
