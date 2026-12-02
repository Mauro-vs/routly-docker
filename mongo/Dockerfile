# MongoDB 7.0 (la 8 da problemas con el kernel de Ubuntu 26.04)
FROM mongo:7.0
LABEL org.opencontainers.image.source=https://github.com/mauro-vs/routly-docker

# Los datos y el script de carga, en la carpeta que MongoDB ejecuta la primera vez
COPY routly.archive 01-restaurar-routly.sh /docker-entrypoint-initdb.d/
