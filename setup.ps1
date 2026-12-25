<#
.SYNOPSIS
    Instalador interactivo para personalizar e instalar la suite de skills de tu estudio de juegos Android (basado en GameCraft).
.PARAMETER ConfigPath
    Ruta opcional a un archivo JSON (ej. studio.config.json) para instalar sin preguntas interactivas.
#>
param(
    [string]$ConfigPath = ""
)

$ErrorActionPreference = "Stop"
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$TemplateSkillsDir = Join-Path $ScriptDir "template\skills"

if (-not (Test-Path $TemplateSkillsDir)) {
    throw "No se encontró la carpeta de plantillas en: $TemplateSkillsDir"
}

$Presets = [ordered]@{
    "1" = @{ Name = "Ámbar Craft (clásico)"; BgDark = "#0E1014"; PanelDark = "#14161A"; BgLight = "#F7F7F8"; AccentDark = "#F59E0B"; AccentLight = "#D97706" }
    "2" = @{ Name = "Esmeralda";             BgDark = "#0E1014"; PanelDark = "#14161A"; BgLight = "#F7F7F8"; AccentDark = "#10B981"; AccentLight = "#059669" }
    "3" = @{ Name = "Cobalto";               BgDark = "#0E1014"; PanelDark = "#14161A"; BgLight = "#F7F7F8"; AccentDark = "#3B82F6"; AccentLight = "#2563EB" }
    "4" = @{ Name = "Terracota";             BgDark = "#0E1014"; PanelDark = "#14161A"; BgLight = "#F7F7F8"; AccentDark = "#F97316"; AccentLight = "#EA580C" }
    "5" = @{ Name = "Rosa Grafito";          BgDark = "#0E1014"; PanelDark = "#14161A"; BgLight = "#F7F7F8"; AccentDark = "#F43F5E"; AccentLight = "#E11D48" }
    "6" = @{ Name = "Blueprint";             BgDark = "#0B1220"; PanelDark = "#111A2E"; BgLight = "#F0F6FC"; AccentDark = "#38BDF8"; AccentLight = "#0284C7" }
    "7" = @{ Name = "Personalizada";         BgDark = "#0E1014"; PanelDark = "#14161A"; BgLight = "#F7F7F8"; AccentDark = "#F59E0B"; AccentLight = "#D97706" }
}

function Ask-Value {
    param([string]$Prompt, [string]$Default = "")
    if ($Default -ne "") {
        $val = Read-Host "$Prompt [$Default]"
        if ([string]::IsNullOrWhiteSpace($val)) { return $Default }
        return $val.Trim()
    } else {
        $val = Read-Host "$Prompt"
        return $val.Trim()
    }
}

function Ask-YesNo {
    param([string]$Prompt, [bool]$Default = $true)
    $hint = if ($Default) { "S/n" } else { "s/N" }
    $val = Read-Host "$Prompt [$hint]"
    if ([string]::IsNullOrWhiteSpace($val)) { return $Default }
    return ($val.Trim().ToLower() -match '^(s|si|sí|y|yes)$')
}

function To-Slug {
    param([string]$Text)
    $s = $Text.ToLower() -replace '[^a-z0-9]+', '-'
    return $s.Trim('-')
}

function To-PkgSlug {
    param([string]$Text)
    return ($Text.ToLower() -replace '[^a-z0-9]', '')
}

if ($ConfigPath -ne "") {
    if (-not (Test-Path $ConfigPath)) { throw "No existe el archivo de config: $ConfigPath" }
    $cfg = Get-Content $ConfigPath -Raw -Encoding UTF8 | ConvertFrom-Json
} else {
    Write-Host ""
    Write-Host "==============================================================" -ForegroundColor Cyan
    Write-Host "   INSTALADOR INTERACTIVO — GAME STUDIO AI KIT" -ForegroundColor Cyan
    Write-Host "   Personaliza tu suite de skills para crear juegos Android" -ForegroundColor Cyan
    Write-Host "==============================================================" -ForegroundColor Cyan
    Write-Host ""

    Write-Host "1) Identidad de tu estudio" -ForegroundColor Yellow
    $brandName   = Ask-Value "Nombre de tu estudio o marca" "MiEstudio"
    $brandSlug   = To-Slug $brandName
    $gameSuffix  = Ask-Value "Sufijo para tus juegos (ej. Craft, Lab, Studio — deja vacio para ninguno)" "Craft"
    $skillPrefix = (Ask-Value "Prefijo para los comandos/skills (ej. gc, pf, ms)" "gc").ToLower() -replace '[^a-z0-9]', ''
    if ([string]::IsNullOrWhiteSpace($skillPrefix)) { $skillPrefix = "gc" }

    $taglineEs = Ask-Value "Eslogan en español" "Juegos minimalistas. Sin publicidad. Hechos con IA."
    $taglineEn = Ask-Value "Eslogan en inglés" "Minimalist games. Zero ads. Made with AI."
    $pkgBase   = Ask-Value "Package ID base de Android" ("com." + (To-PkgSlug $brandName))

    Write-Host ""
    Write-Host "2) Idiomas y badges" -ForegroundColor Yellow
    $languagesRaw = Ask-Value "Idiomas soportados (separados por coma)" "es, en"
    $languages    = @($languagesRaw -split ',' | ForEach-Object { $_.Trim().ToLower() } | Where-Object { $_ -ne '' })
    if ($languages.Count -eq 0) { $languages = @("es", "en") }

    $badge1Es = Ask-Value "Badge 1 (ES, mayúsculas)" "SIN PUBLICIDAD"
    $badge2Es = Ask-Value "Badge 2 (ES, mayúsculas)" "HECHO CON IA"
    $badge1En = Ask-Value "Badge 1 (EN, mayúsculas)" "ZERO ADS"
    $badge2En = Ask-Value "Badge 2 (EN, mayúsculas)" "MADE WITH AI"

    Write-Host ""
    Write-Host "3) Paleta visual y tipografías" -ForegroundColor Yellow
    foreach ($k in $Presets.Keys) {
        $p = $Presets[$k]
        Write-Host ("   {0}) {1}  (Dark: {2}, Acento: {3})" -f $k, $p.Name, $p.BgDark, $p.AccentDark)
    }
    $presetChoice = Ask-Value "Elige un preset de color (1-7)" "1"
    if (-not $Presets.Contains($presetChoice)) { $presetChoice = "1" }
    $chosen = $Presets[$presetChoice]

    $bgDark      = $chosen.BgDark
    $panelDark   = $chosen.PanelDark
    $bgLight     = $chosen.BgLight
    $accentDark  = $chosen.AccentDark
    $accentLight = $chosen.AccentLight

    if ($presetChoice -eq "7") {
        $bgDark      = Ask-Value "Color fondo oscuro (hex)" $bgDark
        $panelDark   = Ask-Value "Color panel oscuro (hex)" $panelDark
        $bgLight     = Ask-Value "Color fondo claro (hex)" $bgLight
        $accentDark  = Ask-Value "Color acento en modo oscuro (hex)" $accentDark
        $accentLight = Ask-Value "Color acento en modo claro (hex)" $accentLight
    }

    $fontDisplay = Ask-Value "Tipografía de títulos (Display)" "Outfit"
    $fontUi      = Ask-Value "Tipografía de interfaz (UI)" "Plus Jakarta Sans"
    $fontMono    = Ask-Value "Tipografía monoespaciada (Timers/Badges)" "JetBrains Mono"

    Write-Host ""
    Write-Host "4) Firebase (ranking mensual opcional — NO guarda secretos)" -ForegroundColor Yellow
    $useFirebase = Ask-YesNo "¿Usarás Firebase para ranking online?" $false
    $firebaseProjectId = "tu-proyecto-firebase"
    $firebaseProjectNumber = "TU_PROJECT_NUMBER"
    if ($useFirebase) {
        $firebaseProjectId     = Ask-Value "Firebase Project ID" $firebaseProjectId
        $firebaseProjectNumber = Ask-Value "Firebase Project Number" $firebaseProjectNumber
    }

    Write-Host ""
    Write-Host "5) Enlaces y contacto (opcionales)" -ForegroundColor Yellow
    $contactEmail = Ask-Value "Email de contacto (para Política de Privacidad)" "contacto@tu-dominio.com"
    $donateUrl    = Ask-Value "URL de donaciones (Ko-fi / BuyMeACoffee / etc.)" "https://tu-sitio.com/donar"
    $playStoreUrl = Ask-Value "URL base de tu página de Google Play" "https://play.google.com/store/apps/dev?id=TU_ID"

    Write-Host ""
    Write-Host "6) Carpeta destino" -ForegroundColor Yellow
    $defaultWorkspace = Join-Path (Split-Path -Parent $ScriptDir) ("juegos-" + $brandSlug)
    $workspaceDir = Ask-Value "Ruta donde instalar tu workspace de juegos" $defaultWorkspace
    $workspaceName = Split-Path -Leaf $workspaceDir
    $initGit = Ask-YesNo "¿Inicializar repositorio git y .gitignore seguro en esa carpeta?" $true

    $cfg = [PSCustomObject]@{
        brandName             = $brandName
        brandSlug             = $brandSlug
        gameSuffix            = $gameSuffix
        skillPrefix           = $skillPrefix
        taglineEs             = $taglineEs
        taglineEn             = $taglineEn
        packageBase           = $pkgBase
        languages             = $languages
        badges                = [PSCustomObject]@{
            es = @($badge1Es, $badge2Es)
            en = @($badge1En, $badge2En)
        }
        colors                = [PSCustomObject]@{
            bgDark      = $bgDark
            panelDark   = $panelDark
            bgLight     = $bgLight
            accentDark  = $accentDark
            accentLight = $accentLight
        }
        fonts                 = [PSCustomObject]@{
            display = $fontDisplay
            ui      = $fontUi
            mono    = $fontMono
        }
        firebase              = [PSCustomObject]@{
            enabled       = $useFirebase
            projectId     = $firebaseProjectId
            projectNumber = $firebaseProjectNumber
        }
        links                 = [PSCustomObject]@{
            contactEmail = $contactEmail
            donateUrl    = $donateUrl
            playStoreUrl = $playStoreUrl
        }
        workspaceDir          = $workspaceDir
        workspaceName         = $workspaceName
        initGit               = $initGit
    }

    Write-Host ""
    Write-Host "-------------------- RESUMEN --------------------" -ForegroundColor Cyan
    Write-Host "Estudio:       $($cfg.brandName) (sufijo: '$($cfg.gameSuffix)')"
    Write-Host "Skills:        $($cfg.skillPrefix)-studio, $($cfg.skillPrefix)-idea, ..."
    Write-Host "Package base:  $($cfg.packageBase).<juego>"
    Write-Host "Paleta:        Dark $($cfg.colors.bgDark) | Light $($cfg.colors.bgLight) | Acento $($cfg.colors.accentDark)"
    Write-Host "Firebase:      $(if ($cfg.firebase.enabled) { $cfg.firebase.projectId } else { 'desactivado' })"
    Write-Host "Destino:       $($cfg.workspaceDir)"
    Write-Host "-------------------------------------------------" -ForegroundColor Cyan
    if (-not (Ask-YesNo "¿Confirmas la instalación con estos datos?" $true)) {
        Write-Host "Instalación cancelada." -ForegroundColor Yellow
        exit 0
    }
}

$workspaceDir = $cfg.workspaceDir.TrimEnd('\', '/')
$workspaceName = if ($cfg.workspaceName) { $cfg.workspaceName } else { Split-Path -Leaf $workspaceDir }
$brandUpper = ($cfg.brandName.ToUpper() -replace '[^A-Z0-9]+', '_')
$brandDir = Join-Path $workspaceDir "brand"
$manualPath = Join-Path $brandDir "MANUAL_DE_MARCA.md"
$tokensPath = Join-Path $brandDir "brand-tokens.json"
$webCatalogPath = Join-Path $brandDir "web\data\games.js"
$skillsDestDir = Join-Path $workspaceDir ".agents\skills"

New-Item -ItemType Directory -Force -Path $workspaceDir, $brandDir, $skillsDestDir | Out-Null

$tokensMap = [ordered]@{
    "{{WORKSPACE_DIR}}"           = $workspaceDir
    "{{WORKSPACE_NAME}}"          = $workspaceName
    "{{MANUAL_PATH}}"             = $manualPath
    "{{TOKENS_PATH}}"             = $tokensPath
    "{{WEB_CATALOG_PATH}}"        = $webCatalogPath
    "{{WEB_CATALOG_REL}}"         = "brand/web/data/games.js"
    "{{FIREBASE_PROJECT_ID}}"     = $cfg.firebase.projectId
    "{{FIREBASE_PROJECT_NUMBER}}" = $cfg.firebase.projectNumber
    "{{PACKAGE_BASE}}"            = $cfg.packageBase
    "{{BRAND_UPPER}}"             = $brandUpper
    "{{BRAND_NAME}}"              = $cfg.brandName
    "{{BRAND_SLUG}}"              = $cfg.brandSlug
    "{{GAME_SUFFIX}}"             = $cfg.gameSuffix
    "{{TAGLINE_ES}}"              = $cfg.taglineEs
    "{{TAGLINE_EN}}"              = $cfg.taglineEn
    "{{BADGE_1_ES}}"              = $cfg.badges.es[0]
    "{{BADGE_2_ES}}"              = $cfg.badges.es[1]
    "{{BADGE_1_EN}}"              = $cfg.badges.en[0]
    "{{BADGE_2_EN}}"              = $cfg.badges.en[1]
    "{{ACCENT_DARK}}"             = $cfg.colors.accentDark
    "{{ACCENT_LIGHT}}"            = $cfg.colors.accentLight
    "{{BG_DARK}}"                 = $cfg.colors.bgDark
    "{{BG_LIGHT}}"                = $cfg.colors.bgLight
    "{{PANEL_DARK}}"              = $cfg.colors.panelDark
    "{{FONT_DISPLAY}}"            = $cfg.fonts.display
    "{{FONT_UI}}"                 = $cfg.fonts.ui
    "{{FONT_MONO}}"               = $cfg.fonts.mono
    "{{CONTACT_EMAIL}}"           = $cfg.links.contactEmail
    "{{DONATE_URL}}"              = $cfg.links.donateUrl
    "{{PLAY_STORE_URL}}"          = $cfg.links.playStoreUrl
    "{{SKILL_PREFIX}}"            = $cfg.skillPrefix
}

# Copy and personalize all skill folders
Get-ChildItem $TemplateSkillsDir -Directory | ForEach-Object {
    $newFolderName = $_.Name -replace '^gc-', ($cfg.skillPrefix + '-')
    $targetSkillDir = Join-Path $skillsDestDir $newFolderName
    if (Test-Path $targetSkillDir) { Remove-Item -Recurse -Force $targetSkillDir }
    New-Item -ItemType Directory -Force -Path $targetSkillDir | Out-Null

    Get-ChildItem $_.FullName -Recurse -File | ForEach-Object {
        $rel = $_.FullName.Substring((Join-Path $TemplateSkillsDir ($_.Directory.Name)).Length)
        # Compute relative path cleanly from source skill folder
        $srcRoot = Split-Path -Parent $_.FullName
        if ($srcRoot -like "*\references") {
            $outDir = Join-Path $targetSkillDir "references"
            New-Item -ItemType Directory -Force -Path $outDir | Out-Null
            $outPath = Join-Path $outDir $_.Name
        } else {
            $outPath = Join-Path $targetSkillDir $_.Name
        }

        $text = [System.IO.File]::ReadAllText($_.FullName, [System.Text.Encoding]::UTF8)
        foreach ($key in $tokensMap.Keys) {
            $text = $text.Replace($key, [string]$tokensMap[$key])
        }
        [System.IO.File]::WriteAllText($outPath, $text, $utf8NoBom)
    }
}

# Generate brand-tokens.json
$brandTokensJson = ($cfg | ConvertTo-Json -Depth 6)
[System.IO.File]::WriteAllText($tokensPath, $brandTokensJson, $utf8NoBom)
[System.IO.File]::WriteAllText((Join-Path $workspaceDir "studio.config.json"), $brandTokensJson, $utf8NoBom)

# Generate MANUAL_DE_MARCA.md
$manualContent = @"
# Manual de Marca — $($cfg.brandName)

> **$($cfg.taglineEs)**
> *$($cfg.taglineEn)*

## Identidad
- **Nombre del estudio:** $($cfg.brandName)
- **Sufijo de juegos:** $(if ($cfg.gameSuffix) { $cfg.gameSuffix } else { "(sin sufijo)" })
- **Package ID base:** ``$($cfg.packageBase).<juego>``
- **Idiomas:** $($cfg.languages -join ", ")
- **Badges ES:** ``$($cfg.badges.es[0])`` · ``$($cfg.badges.es[1])``
- **Badges EN:** ``$($cfg.badges.en[0])`` · ``$($cfg.badges.en[1])``

## Paleta Base
| Token | Oscuro | Claro |
| --- | --- | --- |
| Fondo | ``$($cfg.colors.bgDark)`` | ``$($cfg.colors.bgLight)`` |
| Panel | ``$($cfg.colors.panelDark)`` | ``#FFFFFF`` |
| Acento principal | ``$($cfg.colors.accentDark)`` | ``$($cfg.colors.accentLight)`` |

## Tipografías
- **Display:** ``$($cfg.fonts.display)``
- **UI:** ``$($cfg.fonts.ui)``
- **Monoespaciada:** ``$($cfg.fonts.mono)``

## Enlaces y Contacto
- **Email:** $($cfg.links.contactEmail)
- **Donaciones:** $($cfg.links.donateUrl)
- **Google Play:** $($cfg.links.playStoreUrl)

## Firebase
- **Habilitado:** $(if ($cfg.firebase.enabled) { "Sí" } else { "No" })
- **Project ID:** ``$($cfg.firebase.projectId)``
"@
[System.IO.File]::WriteAllText($manualPath, $manualContent, $utf8NoBom)

# Update game-template.json firebase.enabled if disabled
$gameTplPath = Join-Path $skillsDestDir ($cfg.skillPrefix + "-studio\references\game-template.json")
if (Test-Path $gameTplPath) {
    $gt = Get-Content $gameTplPath -Raw -Encoding UTF8 | ConvertFrom-Json
    $gt.firebase.enabled = [bool]$cfg.firebase.enabled
    $gt.languages = $cfg.languages
    [System.IO.File]::WriteAllText($gameTplPath, ($gt | ConvertTo-Json -Depth 6), $utf8NoBom)
}

# Copy safe .gitignore
$gitignoreSrc = Join-Path $ScriptDir ".gitignore"
if (Test-Path $gitignoreSrc) {
    Copy-Item -Path $gitignoreSrc -Destination (Join-Path $workspaceDir ".gitignore") -Force
}

# Optional git init
if ($cfg.initGit -and (Get-Command git -ErrorAction SilentlyContinue)) {
    Push-Location $workspaceDir
    if (-not (Test-Path ".git")) {
        git init | Out-Null
    }
    Pop-Location
}

Write-Host ""
Write-Host "Instalacion completada con exito en: $workspaceDir" -ForegroundColor Green
Write-Host "Skills instaladas en: $skillsDestDir" -ForegroundColor Green
Write-Host "Configuracion guardada en: $(Join-Path $workspaceDir 'studio.config.json')" -ForegroundColor Green
Write-Host ""
Write-Host "Siguiente paso: abre esa carpeta en tu agente de IA (Antigravity, etc.) y usa '$($cfg.skillPrefix)-studio' para crear tu primer juego." -ForegroundColor Cyan
