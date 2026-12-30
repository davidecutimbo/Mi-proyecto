#!/bin/bash
# Pipeline completo: cortar → animar con HyperFrames → subtítulos
# Uso: ./pipeline.sh input.mp4 start end output_base

if [ $# -ne 4 ]; then
  echo "Uso: $0 input.mp4 start_time end_time nombre_salida"
  echo "Ejemplo: $0 video.mp4 00:00:05 00:00:25 mi-video"
  exit 1
fi

INPUT="$1"
START="$2"
END="$3"
BASE="$4"

CUT_FILE="${BASE}_cut.mp4"
FINAL_FILE="${BASE}_final.mp4"

echo "1/3 Cortando video..."
./scripts/cut_video.sh "$INPUT" "$START" "$END" "$CUT_FILE"

echo "2/3 (Opcional) Aquí iría la animación con HyperFrames si tienes un proyecto listo"
echo "   Puedes usar: ./scripts/hyperframe_animate.sh examples/mi-animacion/"

echo "3/3 Generando subtítulos..."
./scripts/generate_captions.sh "$CUT_FILE"

echo "Listo. Archivos generados:"
echo "- $CUT_FILE"
echo "- ${CUT_FILE%.*}.srt"
