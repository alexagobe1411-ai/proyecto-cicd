# Receta para construir la imagen (el "paquete") de la aplicación
FROM node:22-alpine
WORKDIR /app

# 1. Instalar las dependencias
COPY package*.json ./
RUN npm ci

# 2. Copiar el código
COPY . .

EXPOSE 3000
CMD ["node", "src/server.js"]
