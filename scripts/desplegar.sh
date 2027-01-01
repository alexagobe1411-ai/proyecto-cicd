#!/bin/bash
# Uso: desplegar.sh <nombre del contenedor> <puerto> <entorno>
# La variable IMAGEN la pone Jenkins (por ejemplo miapp:7)
set -e
NOMBRE=$1
PUERTO=$2
ENTORNO=$3

# Quitar la versión anterior, si existe
docker rm -f "$NOMBRE" 2>/dev/null || true

# Arrancar la versión nueva
docker run -d --name "$NOMBRE" --restart unless-stopped \
  -p "$PUERTO:3000" \
  -e ENTORNO="$ENTORNO" \
  -e VERSION="$BUILD_NUMBER" \
  "$IMAGEN"
