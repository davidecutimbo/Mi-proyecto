# Mi-proyecto

Pipeline de video con:

- **HyperFrames**: animaciones y composición (HTML → video)
- **FFmpeg**: cortes y render final
- **Whisper**: subtítulos automáticos (.srt)

## Estructura

```
scripts/
  # Versiones Bash (Linux / Git Bash / WSL)
  cut_video.sh
  hyperframe_animate.sh
  generate_captions.sh
  pipeline.sh

  # Versiones PowerShell (Windows)
  cut_video.ps1
  hyperframe_animate.ps1
  generate_captions.ps1
  pipeline.ps1
examples/
  README.md
```

## Requisitos

- **Windows**: FFmpeg, Python + openai-whisper, Node.js
- **Linux/macOS**: lo mismo + bash

## Uso en Windows (PowerShell)

1. Cortar video:
   ```powershell
   .\scripts\cut_video.ps1 -Input video.mp4 -Start "00:00:10" -End "00:00:30" -Output corte.mp4
   ```

2. Generar subtítulos:
   ```powershell
   .\scripts\generate_captions.ps1 -Input video.mp4
   ```

3. Renderizar HyperFrames:
   ```powershell
   .\scripts\hyperframe_animate.ps1 -ProjectDir examples/mi-animacion
   ```

4. Pipeline:
   ```powershell
   .\scripts\pipeline.ps1 -Input video.mp4 -Start "00:00:05" -End "00:00:25" -Base mi-video
   ```

## Uso en Linux / Git Bash / WSL

```bash
chmod +x scripts/*.sh
./scripts/cut_video.sh input.mp4 00:00:10 00:00:30 output.mp4
```
