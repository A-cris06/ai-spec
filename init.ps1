# init.ps1 — Inicializa la estructura AI-SPEC para un nuevo proyecto
# Uso: .\init.ps1 -ProjectName "mi-proyecto"

param(
    [Parameter(Mandatory=$true)]
    [string]$ProjectName
)

$ProjectSlug = $ProjectName.ToLower() -replace '\s+', '-'
$TargetDir   = "projects/$ProjectSlug"
$TemplateDir = "templates"

if (Test-Path $TargetDir) {
    Write-Error "Ya existe un proyecto con el nombre '$ProjectSlug' en $TargetDir"
    exit 1
}

Write-Host "Creando estructura AI-SPEC para: $ProjectName" -ForegroundColor Cyan

# Crear estructura de directorios
New-Item -ItemType Directory -Path "$TargetDir/specs/functional"  -Force | Out-Null
New-Item -ItemType Directory -Path "$TargetDir/specs/technical"   -Force | Out-Null
New-Item -ItemType Directory -Path "$TargetDir/.github"           -Force | Out-Null
New-Item -ItemType Directory -Path "$TargetDir/openspec/specs"    -Force | Out-Null
New-Item -ItemType Directory -Path "$TargetDir/openspec/changes/archive" -Force | Out-Null

# Función para copiar y reemplazar placeholders
function Copy-Template {
    param([string]$Source, [string]$Destination)
    $content = Get-Content $Source -Raw -Encoding UTF8
    $content = $content -replace '\{\{PROJECT_NAME\}\}',  $ProjectName
    $content = $content -replace '\{\{PROJECT_SLUG\}\}',  $ProjectSlug
    Set-Content -Path $Destination -Value $content -Encoding UTF8
}

# Copiar templates con placeholders reemplazados
Copy-Template "$TemplateDir/CLAUDE.md"                                  "$TargetDir/CLAUDE.md"
Copy-Template "$TemplateDir/.github/copilot-instructions.md"            "$TargetDir/.github/copilot-instructions.md"
Copy-Template "$TemplateDir/specs/base-standards.md"                    "$TargetDir/specs/base-standards.md"
Copy-Template "$TemplateDir/specs/data-model.md"                        "$TargetDir/specs/data-model.md"
Copy-Template "$TemplateDir/specs/functional/feature.md"                "$TargetDir/specs/functional/feature.md"
Copy-Template "$TemplateDir/specs/technical/architecture.md"            "$TargetDir/specs/technical/architecture.md"
Copy-Template "$TemplateDir/specs/technical/api-contracts.md"           "$TargetDir/specs/technical/api-contracts.md"
Copy-Template "$TemplateDir/specs/technical/database-schema.md"         "$TargetDir/specs/technical/database-schema.md"

Write-Host ""
Write-Host "Estructura creada en: $TargetDir" -ForegroundColor Green
Write-Host ""
Write-Host "Proximos pasos:" -ForegroundColor Yellow
Write-Host "  1. Rellena los ficheros en $TargetDir/specs/ con el contexto del proyecto"
Write-Host "  2. Completa $TargetDir/CLAUDE.md y $TargetDir/.github/copilot-instructions.md"
Write-Host "  3. Copia al proyecto:"
Write-Host "     copy $TargetDir\CLAUDE.md ..\$ProjectSlug\CLAUDE.md"
Write-Host "     copy $TargetDir\.github\copilot-instructions.md ..\$ProjectSlug\.github\copilot-instructions.md"
