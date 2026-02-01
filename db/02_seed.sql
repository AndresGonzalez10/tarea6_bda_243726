-- Insertar Planes
INSERT INTO planes (nombre, precio_mensual) VALUES 
('Básico', 30.00),
('Premium', 55.00),
('VIP', 80.00);

-- Insertar Socios
INSERT INTO socios (nombre, email, fecha_registro, estado) VALUES 
('Juan Pérez', 'juan@mail.com', '2025-01-10', 'activo'),
('María García', 'maria@mail.com', '2025-01-15', 'activo'),
('Carlos López', 'carlos@mail.com', '2025-02-01', 'activo'),
('Ana Martínez', 'ana@mail.com', '2025-02-05', 'inactivo'),
('Luis Rodríguez', 'luis@mail.com', '2025-02-10', 'activo'),
('Sofía Hernández', 'sofia@mail.com', '2025-02-12', 'activo'),
('Diego Ruiz', 'diego@mail.com', '2025-02-15', 'activo'),
('Elena Gómez', 'elena@mail.com', '2025-02-18', 'activo'),
('Miguel Torres', 'miguel@mail.com', '2025-02-20', 'activo'),
('Lucía Díaz', 'lucia@mail.com', '2025-02-22', 'activo');

-- Insertar Suscripciones 
INSERT INTO suscripciones (socio_id, plan_id, fecha_inicio, fecha_fin, activo) VALUES 
(1, 1, '2025-01-10', '2026-01-10', true),
(2, 2, '2025-01-15', '2026-01-15', true),
(3, 3, '2025-02-01', '2026-02-01', true),
(4, 1, '2025-02-05', '2025-03-05', false),
(5, 2, '2025-02-10', '2026-02-10', true);

-- Insertar Asistencias 
INSERT INTO asistencias (socio_id, area_entrenamiento) VALUES 
(1, 'Pesas'), (1, 'Pesas'), (1, 'Cardio'),
(2, 'Yoga'), (2, 'Yoga'), (2, 'Pesas'), (2, 'Yoga'),
(3, 'Box'), (3, 'Box'), (3, 'Box'), (3, 'Box'), (3, 'Box'),
(5, 'Pesas'), (5, 'Pesas'),
(6, 'Cardio'), (7, 'Cardio'), (8, 'Cardio'), (9, 'Cardio'), (10, 'Cardio');

-- Insertar Pagos 
INSERT INTO pagos (socio_id, monto) VALUES 
(1, 30.00), (1, 30.00), 
(2, 55.00), (2, 55.00),
(3, 80.00), (3, 80.00), (3, 80.00), 
(5, 55.00),
(6, 30.00),
(7, 55.00);