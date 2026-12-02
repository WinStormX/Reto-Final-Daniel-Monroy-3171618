# Imagen de tu sistema: la app de referencia más las migraciones de tu dominio.
# Construir: docker compose build app
FROM reto-base:1

# Código local de Ferretería: API adaptada y frontend propio.
COPY app/app/ ./app/
COPY app/static/ ./static/
COPY migraciones/ ./migrations/

ARG APP_VERSION=dev
ENV APP_VERSION=${APP_VERSION}
