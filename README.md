# Mi-proyecto

Pipeline de video con:

- **HyperFrames**: animaciones y composición (HTML → video)
- **FFmpeg**: cortes y render final
- **Whisper**: subtítulos automáticos (.srt)

## Estructura

```
scripts/
  cut_video.sh      # Cortes con FFmpeg
  generate_captions.sh  # Subtítulos con Whisper
examples/
  README.md
```

## Requisitos locales

- Node.js 22+
- FFmpeg
- Python + openai-whisper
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

3. Para HyperFrames, crea un proyecto:
   ```bash
   npx hyperframes init mi-animacion
   ```
