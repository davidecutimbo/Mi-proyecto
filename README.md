# Mi-proyecto

Pipeline de video con:

- **HyperFrames**: animaciones y composición (HTML → video)
- **FFmpeg**: cortes y render final
- **Whisper**: subtítulos automáticos (.srt)

## Estructura

```
scripts/
  cut_video.sh              # Cortes con FFmpeg
  hyperframe_animate.sh     # Render de proyectos HyperFrames
  generate_captions.sh      # Subtítulos con Whisper
  pipeline.sh               # Pipeline de ejemplo
examples/
  README.md
```

## Requisitos locales

- Node.js 22+
- FFmpeg
- Python + openai-whisper (`pip install openai-whisper`)
- HyperFrames CLI: `npx hyperframes`

## Uso básico

1. Cortar video:
   ```bash
   ./scripts/cut_video.sh input.mp4 00:00:10 00:00:30 output.mp4
   ```

2. Generar subtítulos:
   ```bash
   ./scripts/generate_captions.sh video.mp4
   ```

3. Crear y renderizar un proyecto HyperFrames:
   ```bash
   npx hyperframes init examples/mi-animacion
   # Edita examples/mi-animacion/index.html
   ./scripts/hyperframe_animate.sh examples/mi-animacion/
   ```

4. Pipeline de ejemplo:
   ```bash
   ./scripts/pipeline.sh video.mp4 00:00:05 00:00:25 mi-video
   ```
