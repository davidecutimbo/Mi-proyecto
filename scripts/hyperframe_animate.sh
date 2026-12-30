#!/bin/bash
# Uso: ./hyperframe_animate.sh proyecto-hyperframes/
# Renderiza un proyecto de HyperFrames (carpeta con index.html)

if [ $# -ne 1 ]; then
  echo "Uso: $0 carpeta-del-proyecto-hyperframes/"
  echo "Ejemplo: $0 examples/mi-animacion/"
  exit 1
fi

PROJECT_DIR="$1"

if [ ! -d "$PROJECT_DIR" ]; then
  echo "Error: la carpeta $PROJECT_DIR no existe"
  exit 1
fi

cd "$PROJECT_DIR" || exit 1

echo "Renderizando proyecto HyperFrames en: $PROJECT_DIR"
npx hyperframes render

echo "Render completado. Busca el archivo .mp4 en la carpeta del proyecto."
