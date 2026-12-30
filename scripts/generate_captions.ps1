# Uso: .\scripts\generate_captions.ps1 -Input video.mp4
param(
    [Parameter(Mandatory=$true)][string]$Input
)

whisper $Input --language Spanish --output_format srt
Write-Host "Subtítulos generados"
