-- Borrar si existe para evitar errores al reiniciar docker
DROP ROLE IF EXISTS app_user;

CREATE ROLE app_user WITH LOGIN PASSWORD 'gym_password_123';
GRANT CONNECT ON DATABASE fittrack_db TO app_user;
GRANT USAGE ON SCHEMA public TO app_user;

-- Solo permiso de lectura en las vistas [cite: 47]
GRANT SELECT ON ALL VIEWS IN SCHEMA public TO app_user;