# =============================================================================
# INNOVATECH CHILE — alumnos-datos/Dockerfile
# Imagen personalizada de PostgreSQL con inicialización automática del esquema.
# PostgreSQL ejecuta automáticamente los .sql dentro de /docker-entrypoint-initdb.d/
# al crear la base de datos por primera vez.
# =============================================================================

FROM postgres:16

# Copia el script SQL de inicialización.
# Se ejecuta automáticamente la primera vez que el contenedor levanta
# y la carpeta de datos está vacía (comportamiento nativo de postgres:16).
COPY init.sql /docker-entrypoint-initdb.d/init.sql
