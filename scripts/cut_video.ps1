# Uso: .\scripts\cut_video.ps1 -Input video.mp4 -Start "00:00:10" -End "00:00:30" -Output corte.mp4
param(
    [Parameter(Mandatory=$true)][string]$Input,
    [Parameter(Mandatory=$true)][string]$Start,
    [Parameter(Mandatory=$true)][string]$End,
    [Parameter(Mandatory=$true)][string]$Output
)

ffmpeg -i $Input -ss $Start -to $End -c copy $Output
Write-Host "Corte guardado en: $Output"
