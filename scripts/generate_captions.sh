#!/bin/bash
# Uso: ./generate_captions.sh video.mp4
# Genera un archivo .srt con Whisper

if [ $# -ne 1 ]; then
  echo "Uso: $0 video.mp4"
  exit 1
fi

whisper "$1" --language Spanish --output_format srt
echo "Subtítulos generados: ${1%.*}.srt"
