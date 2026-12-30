#!/bin/bash
# Uso: ./cut_video.sh input.mp4 start end output.mp4
# Ejemplo: ./cut_video.sh video.mp4 00:00:10 00:00:30 corte.mp4

if [ $# -ne 4 ]; then
  echo "Uso: $0 input.mp4 start_time end_time output.mp4"
  exit 1
fi

ffmpeg -i "$1" -ss "$2" -to "$3" -c copy "$4"
echo "Corte guardado en: $4"
