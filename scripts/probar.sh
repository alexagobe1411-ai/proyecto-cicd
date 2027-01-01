#!/bin/bash
# Uso: probar.sh <puerto> <entorno>
# Comprueba que la aplicación desplegada responde y que es la versión correcta
set -e
URL="http://localhost:$1"
ENTORNO=$2

# Prueba 1: responde, y con la versión que se acaba de desplegar
VERSION=$(curl -sf --retry 10 --retry-delay 1 --retry-all-errors "$URL/version")
if [ "$VERSION" != "$BUILD_NUMBER" ]; then
  echo "ERROR: se esperaba la versión $BUILD_NUMBER y hay la $VERSION"
  exit 1
fi

# Prueba 2: la página muestra el entorno correcto
curl -sf "$URL/" | grep -q "en $ENTORNO</h1>" || { echo "ERROR: la página no muestra $ENTORNO"; exit 1; }

echo "PRUEBAS CORRECTAS: versión $VERSION en $ENTORNO"
