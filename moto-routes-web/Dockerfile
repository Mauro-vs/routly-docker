# ---------- Fase 1: compilar Angular con Node ----------
FROM node:22-alpine AS build
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci
COPY . .
RUN npx ng build

# ---------- Fase 2: servir los archivos compilados con Nginx ----------
FROM nginx:alpine
LABEL org.opencontainers.image.source=https://github.com/mauro-vs/routly-docker
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /app/dist/moto-routes-web/browser /usr/share/nginx/html
EXPOSE 80
