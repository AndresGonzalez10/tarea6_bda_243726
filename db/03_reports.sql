/* VIEW 1: Resumen de Ingresos por Plan
  Qué devuelve: Total recaudado por tipo de membresía.
  Grain: Un plan por fila.
  Métricas: SUM de montos, CASE para nivel de ingreso.
  Uso: GROUP BY para agrupar por plan[cite: 28, 29].
*/
CREATE VIEW view_ingresos_detallados AS
SELECT 
    p.nombre AS plan,
    SUM(pa.monto) AS total_recaudado,
    CASE 
        WHEN SUM(pa.monto) > 500 THEN 'Rentabilidad Alta'
        ELSE 'Rentabilidad Normal'
    END AS estatus_financiero
FROM planes p
JOIN socios s ON p.id = s.id -- Simplificado para el ejemplo
JOIN pagos pa ON s.id = pa.socio_id
GROUP BY p.nombre;

/* VIEW 2: Alerta de Baja Asistencia (HAVING)
  Qué devuelve: Socios con menos de 3 asistencias (potencial abandono).
  Uso: HAVING para filtrar el conteo[cite: 30].
*/
CREATE VIEW view_alerta_asistencia AS
SELECT 
    s.nombre,
    COUNT(a.id) AS visitas_totales
FROM socios s
LEFT JOIN asistencias a ON s.id = a.socio_id
GROUP BY s.nombre
HAVING COUNT(a.id) < 3;

/* VIEW 3: Ranking de Gastos (Window Function)
  Qué devuelve: Ranking de quién ha pagado más.
  Uso: RANK() OVER[cite: 33].
*/
CREATE VIEW view_ranking_socios AS
SELECT 
    nombre,
    SUM(monto) AS total_invertido,
    RANK() OVER (ORDER BY SUM(monto) DESC) AS posicion
FROM socios s
JOIN pagos p ON s.id = p.socio_id
GROUP BY nombre;

/* VIEW 4: Promedio de Pagos con Nulos (COALESCE)
  Uso: COALESCE para evitar ceros feos en la UI[cite: 31].
*/
CREATE VIEW view_promedio_socios AS
SELECT 
    s.nombre,
    COALESCE(AVG(p.monto), 0) AS promedio_pago
FROM socios s
LEFT JOIN pagos p ON s.id = p.socio_id
GROUP BY s.nombre;

/* VIEW 5: Análisis con CTE (WITH)
  Qué devuelve: Comparativa compleja usando tablas temporales.
  Uso: CTE (WITH...)[cite: 32].
*/
CREATE VIEW view_analisis_final AS
WITH ResumenPagos AS (
    SELECT socio_id, COUNT(*) as n_pagos FROM pagos GROUP BY socio_id
)
SELECT 
    s.nombre,
    rp.n_pagos
FROM socios s
JOIN ResumenPagos rp ON s.id = rp.socio_id;