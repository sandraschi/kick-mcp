param(
    [switch]$Headless,
    [switch]$BackendOnly,
    [switch]$FrontendOnly,
    [switch]$NoBrowser
)

# Fleet-standard delegate: the real launcher is web_sota\start.ps1 (central
# engine + repo fleet-start.config.ps1). The previous root script referenced
# an undefined $ProjectRoot (helper never loaded) and ran only
# `uv run -m kick_mcp --http` in the foreground, so the vite frontend never
# started and every smoke failed with "Frontend: not ready".
$delegate = Join-Path $PSScriptRoot "web_sota\start.ps1"
if (-not (Test-Path $delegate)) {
    Write-Host "ERROR: Missing $delegate" -ForegroundColor Red
    exit 1
}

$args = @('-NoProfile', '-ExecutionPolicy', 'Bypass', '-File', $delegate)
if ($Headless) { $args += '-Headless' }
if ($BackendOnly) { $args += '-BackendOnly' }
if ($FrontendOnly) { $args += '-FrontendOnly' }
if ($NoBrowser) { $args += '-NoBrowser' }

& powershell.exe @args
exit $LASTEXITCODE
