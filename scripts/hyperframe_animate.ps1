# Uso: .\scripts\hyperframe_animate.ps1 -ProjectDir examples/mi-animacion
param(
    [Parameter(Mandatory=$true)][string]$ProjectDir
)

if (-not (Test-Path $ProjectDir)) {
    Write-Error "La carpeta $ProjectDir no existe"
    exit 1
}

Push-Location $ProjectDir
Write-Host "Renderizando proyecto HyperFrames en: $ProjectDir"
npx hyperframes render
Pop-Location
Write-Host "Render completado."
