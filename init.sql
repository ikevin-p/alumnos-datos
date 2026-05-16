-- =============================================================================
-- INNOVATECH CHILE — init.sql
-- Script de inicialización de la base de datos.
-- Se ejecuta automáticamente cuando el contenedor arranca por primera vez.
-- =============================================================================

-- Crear la base de datos (ya existe por POSTGRES_DB, pero por si acaso)
-- CREATE DATABASE IF NOT EXISTS alumnos;  -- No necesario, POSTGRES_DB lo crea

-- Tabla principal de alumnos
CREATE TABLE IF NOT EXISTS alumnos (
    id          SERIAL PRIMARY KEY,
    nombre      VARCHAR(100) NOT NULL,
    apellido    VARCHAR(100) NOT NULL,
    email       VARCHAR(150) UNIQUE NOT NULL,
    carrera     VARCHAR(150),
    created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Datos de prueba para verificar la conexión Front → Back → DB
INSERT INTO alumnos (nombre, apellido, email, carrera) VALUES
    ('Juan',    'Pérez',    'juan.perez@innovatech.cl',    'Ingeniería en Informática'),
    ('María',   'González', 'maria.gonzalez@innovatech.cl','Ingeniería en Informática'),
    ('Carlos',  'López',    'carlos.lopez@innovatech.cl',  'Administración de Empresas')
ON CONFLICT (email) DO NOTHING;
