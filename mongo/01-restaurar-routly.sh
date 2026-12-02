#!/bin/bash
# Se ejecuta SOLO la primera vez que arranca el contenedor (volumen vacío).
# Restaura la base de datos moto_routes entera (todas sus colecciones) desde routly.archive.
set -e
mongorestore \
  --username "$MONGO_INITDB_ROOT_USERNAME" \
  --password "$MONGO_INITDB_ROOT_PASSWORD" \
  --authenticationDatabase admin \
  --archive=/docker-entrypoint-initdb.d/routly.archive
