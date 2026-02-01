# FitTrack Reports - Documentación Técnica

## Justificación de Índices (db/indexes.sql)
Se crearon 3 índices estratégicos para optimizar las VIEWS:
1. [cite_start]**idx_pagos_socio**: Mejora los JOINs entre la tabla `socios` y `pagos` en los reportes de ingresos[cite: 42].
2. [cite_start]**idx_asistencias_socio**: Optimiza el conteo de asistencias (COUNT) usado en la vista de alerta de abandono[cite: 42].
3. [cite_start]**idx_area_entrenamiento**: Acelera el filtrado y agrupamiento por áreas del gimnasio[cite: 42].

## Seguridad y Roles (db/roles.sql)
Se configuró el rol `app_user` para cumplir con el principio de menor privilegio:
* [cite_start]La aplicación no tiene acceso a las tablas base, solo a las vistas mediante `SELECT`[cite: 47].
* [cite_start]No se utiliza el superusuario `postgres` para la conexión de la app[cite: 46].