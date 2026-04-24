# setup.ps1 — Configura el contexto IA en cualquier proyecto
#
# PRIMERA VEZ en un proyecto nuevo (sin clonar ai-spec):
#   irm "https://raw.githubusercontent.com/A-cris06/ai-spec/main/setup.ps1" | iex
#
# TRAS CLONAR un proyecto que ya usa ai-spec:
#   .\setup.ps1
#
# Que hace:
#   1. Si no existe context.md → lo descarga desde ai-spec (GitHub)
#   2. Crea CLAUDE.md y .github/copilot-instructions.md como enlaces a context.md
#   3. Editar context.md una vez actualiza ambas herramientas IA automaticamente

$AI_SPEC_TEMPLATE = "https://raw.githubusercontent.com/A-cris06/ai-spec/main/templates/context.md"

# Resolver la raiz del proyecto (funciona tanto ejecutado desde archivo como con irm | iex)
$Root = if ($PSScriptRoot -and (Test-Path $PSScriptRoot)) { $PSScriptRoot } else { (Get-Location).Path }

$ContextFile = Join-Path $Root "context.md"
$ClaudeDest  = Join-Path $Root "CLAUDE.md"
$CopilotDest = Join-Path $Root ".github\copilot-instructions.md"

Write-Host ""
Write-Host "AI-SPEC Setup" -ForegroundColor Cyan
Write-Host "=============" -ForegroundColor Cyan

# ── 1. Descargar plantilla si no existe context.md ────────────────────────────
if (-not (Test-Path $ContextFile)) {
    Write-Host ""
    Write-Host "Descargando plantilla context.md desde ai-spec..." -ForegroundColor Yellow
    try {
        $ProjectName = Split-Path $Root -Leaf
        $ProjectSlug = $ProjectName.ToLower() -replace '\s+', '-'
        $raw = (Invoke-WebRequest -Uri $AI_SPEC_TEMPLATE -UseBasicParsing -ErrorAction Stop).Content
        $raw = $raw -replace '\{\{PROJECT_NAME\}\}', $ProjectName
        $raw = $raw -replace '\{\{PROJECT_SLUG\}\}', $ProjectSlug
        [System.IO.File]::WriteAllText($ContextFile, $raw, [System.Text.Encoding]::UTF8)
        Write-Host "  OK — context.md creado" -ForegroundColor Green
        Write-Host ""
        Write-Host "  >> Rellena context.md con el contexto de tu proyecto" -ForegroundColor Magenta
        Write-Host "     antes de empezar a usar Claude Code o Copilot." -ForegroundColor Magenta
    } catch {
        Write-Error "No se pudo descargar la plantilla: $_"
        Write-Host "  Descarga manual: $AI_SPEC_TEMPLATE" -ForegroundColor Yellow
        exit 1
    }
} else {
    Write-Host ""
    Write-Host "  context.md ya existe — recreando enlaces..." -ForegroundColor DarkGray
}

# ── 2. Preparar directorio .github ───────────────────────────────────────────
New-Item -ItemType Directory -Path (Join-Path $Root ".github") -Force | Out-Null

# ── 3. Crear enlaces ─────────────────────────────────────────────────────────
if (Test-Path $ClaudeDest)  { Remove-Item $ClaudeDest  -Force }
if (Test-Path $CopilotDest) { Remove-Item $CopilotDest -Force }

function Create-Link($Destination, $RelTarget, $AbsSource) {
    # Intenta symlink (requiere Modo Desarrollador o admin en Windows)
    try {
        New-Item -ItemType SymbolicLink -Path $Destination -Target $RelTarget -ErrorAction Stop | Out-Null
        Write-Host "  [symlink]  $(Split-Path $Destination -Leaf)  ->  $RelTarget" -ForegroundColor Green
        return
    } catch { }

    # Fallback: hardlink (sin permisos especiales, mismo volumen)
    $r = cmd /c "mklink /H `"$Destination`" `"$AbsSource`"" 2>&1
    if ($LASTEXITCODE -eq 0) {
        Write-Host "  [hardlink] $(Split-Path $Destination -Leaf)  <->  context.md" -ForegroundColor Yellow
    } else {
        Write-Error "No se pudo crear el enlace '$Destination': $r"
        exit 1
    }
}

Write-Host ""
Write-Host "Enlazando herramientas IA a context.md:" -ForegroundColor Cyan
Create-Link -Destination $ClaudeDest  -RelTarget "context.md"    -AbsSource $ContextFile
Create-Link -Destination $CopilotDest -RelTarget "..\context.md" -AbsSource $ContextFile

Write-Host ""
Write-Host "Listo." -ForegroundColor Green
Write-Host "  Edita context.md una vez y Claude Code + Copilot se actualizan solos." -ForegroundColor Green
Write-Host ""
