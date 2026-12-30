# Uso: .\scripts\pipeline.ps1 -Input video.mp4 -Start "00:00:05" -End "00:00:25" -Base mi-video
param(
    [Parameter(Mandatory=$true)][string]$Input,
    [Parameter(Mandatory=$true)][string]$Start,
    [Parameter(Mandatory=$true)][string]$End,
    [Parameter(Mandatory=$true)][string]$Base
)

$CutFile = "${Base}_cut.mp4"

Write-Host "1/3 Cortando video..."
& ".\scripts\cut_video.ps1" -Input $Input -Start $Start -End $End -Output $CutFile

Write-Host "2/3 (Opcional) Aquí iría HyperFrames"
Write-Host "   Puedes usar: .\scripts\hyperframe_animate.ps1 -ProjectDir examples/mi-animacion"

Write-Host "3/3 Generando subtítulos..."
& ".\scripts\generate_captions.ps1" -Input $CutFile

Write-Host "Listo."
