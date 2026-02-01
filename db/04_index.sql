-- Índice para acelerar las búsquedas por socio en pagos y asistencias
CREATE INDEX idx_pagos_socio ON pagos(socio_id);
CREATE INDEX idx_asistencias_socio ON asistencias(socio_id);

-- Índice para el área de entrenamiento (usado en filtros de reportes)
CREATE INDEX idx_area_entrenamiento ON asistencias(area_entrenamiento);

-- Justificación: Estos índices reducen el costo de los JOIN de O(N^2) a O(N log N).