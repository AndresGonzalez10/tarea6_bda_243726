-- 1. Catálogo de planes
CREATE TABLE planes (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    precio_mensual DECIMAL(10,2) NOT NULL
);

-- 2. Tabla de socios
CREATE TABLE socios (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    fecha_registro DATE DEFAULT CURRENT_DATE,
    estado VARCHAR(20) DEFAULT 'activo'
);

-- 3. Suscripciones (Faltaba en tu esquema)
CREATE TABLE suscripciones (
    id SERIAL PRIMARY KEY,
    socio_id INTEGER REFERENCES socios(id) ON DELETE CASCADE,
    plan_id INTEGER REFERENCES planes(id),
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL,
    activo BOOLEAN DEFAULT true
);

-- 4. Registro de asistencias
CREATE TABLE asistencias (
    id SERIAL PRIMARY KEY,
    socio_id INTEGER REFERENCES socios(id) ON DELETE CASCADE,
    fecha_entrada TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    area_entrenamiento VARCHAR(50)
);

-- 5. Pagos realizados
CREATE TABLE pagos (
    id SERIAL PRIMARY KEY,
    socio_id INTEGER REFERENCES socios(id) ON DELETE CASCADE,
    monto DECIMAL(10,2) NOT NULL,
    fecha_pago TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);