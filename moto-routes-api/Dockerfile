# 1. Imagen base: Linux Alpine con Node.js 26
FROM node:26-alpine
LABEL org.opencontainers.image.source=https://github.com/mauro-vs/routly-docker

# 2. Carpeta de trabajo dentro de la imagen
WORKDIR /app

# 3. Primero solo las dependencias (capa que se queda en caché)
COPY package.json package-lock.json ./
RUN npm ci --omit=dev

# 4. Después, el resto del código
COPY . .

# 5. Carpetas donde la app escribe (fotos de opiniones y logs de morgan), del usuario node
RUN mkdir -p uploads/reviews logs && chown -R node:node uploads logs

# 6. Usuario sin privilegios
USER node

# 7. Puerto en el que escucha la API (solo documentación)
EXPOSE 3000

# 8. Comando de arranque
CMD ["node", "src/server.js"]
