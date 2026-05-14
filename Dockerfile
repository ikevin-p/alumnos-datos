FROM postgres:16-alpine

# Copiamos el script de inicialización
COPY init.sql /docker-entrypoint-initdb.d/

# Exponemos el puerto
EXPOSE 5432
