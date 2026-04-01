-- ============================================
-- Proyecto: SQL Análisis de Comportamiento de Clientes
-- Archivo: 03_consultas_negocio.sql
-- ============================================

-- =========================================================
-- 1. Ventas totales por categoría
-- Objetivo: identificar qué categorías generan más ingresos
-- =========================================================
SELECT
    p.categoria,
    SUM(p.precio * d.cantidad) AS ventas_totales
FROM detalle_orden d
JOIN productos p
    ON d.producto_id = p.producto_id
JOIN ordenes o
    ON d.orden_id = o.orden_id
WHERE o.estado = 'completada'
GROUP BY p.categoria
ORDER BY ventas_totales DESC;


-- =========================================================
-- 2. Top 5 productos con mayor ingreso generado
-- Objetivo: detectar los productos más valiosos para el negocio
-- =========================================================
SELECT
    p.nombre_producto,
    p.categoria,
    SUM(p.precio * d.cantidad) AS ingreso_total
FROM detalle_orden d
JOIN productos p
    ON d.producto_id = p.producto_id
JOIN ordenes o
    ON d.orden_id = o.orden_id
WHERE o.estado = 'completada'
GROUP BY p.nombre_producto, p.categoria
ORDER BY ingreso_total DESC
LIMIT 5;


-- =========================================================
-- 3. Gasto total por cliente
-- Objetivo: conocer qué clientes aportan mayor valor económico
-- =========================================================
SELECT
    c.cliente_id,
    c.nombre,
    SUM(p.precio * d.cantidad) AS gasto_total
FROM clientes c
JOIN ordenes o
    ON c.cliente_id = o.cliente_id
JOIN detalle_orden d
    ON o.orden_id = d.orden_id
JOIN productos p
    ON d.producto_id = p.producto_id
WHERE o.estado = 'completada'
GROUP BY c.cliente_id, c.nombre
ORDER BY gasto_total DESC;


-- =========================================================
-- 4. Ticket promedio por orden
-- Objetivo: medir el valor promedio de cada compra completada
-- =========================================================
WITH total_por_orden AS (
    SELECT
        o.orden_id,
        SUM(p.precio * d.cantidad) AS total_orden
    FROM ordenes o
    JOIN detalle_orden d
        ON o.orden_id = d.orden_id
    JOIN productos p
        ON d.producto_id = p.producto_id
    WHERE o.estado = 'completada'
    GROUP BY o.orden_id
)
SELECT
    ROUND(AVG(total_orden), 2) AS ticket_promedio
FROM total_por_orden;


-- =========================================================
-- 5. Evolución mensual de ventas
-- Objetivo: observar la dinámica temporal del negocio
-- =========================================================
SELECT
    DATE_TRUNC('month', o.fecha_orden)::date AS mes,
    SUM(p.precio * d.cantidad) AS ventas_mensuales
FROM ordenes o
JOIN detalle_orden d
    ON o.orden_id = d.orden_id
JOIN productos p
    ON d.producto_id = p.producto_id
WHERE o.estado = 'completada'
GROUP BY DATE_TRUNC('month', o.fecha_orden)::date
ORDER BY mes;


-- =========================================================
-- 6. Cantidad de órdenes por canal
-- Objetivo: comparar el peso relativo de web vs app
-- =========================================================
SELECT
    canal,
    COUNT(*) AS cantidad_ordenes
FROM ordenes
WHERE estado = 'completada'
GROUP BY canal
ORDER BY cantidad_ordenes DESC;


-- =========================================================
-- 7. Clientes con más de una compra completada
-- Objetivo: detectar recurrencia básica de clientes
-- =========================================================
SELECT
    c.cliente_id,
    c.nombre,
    COUNT(o.orden_id) AS total_compras
FROM clientes c
JOIN ordenes o
    ON c.cliente_id = o.cliente_id
WHERE o.estado = 'completada'
GROUP BY c.cliente_id, c.nombre
HAVING COUNT(o.orden_id) > 1
ORDER BY total_compras DESC, c.nombre;


-- =========================================================
-- 8. Productos que nunca se han vendido
-- Objetivo: identificar oportunidades de revisión de catálogo
-- =========================================================
SELECT
    p.producto_id,
    p.nombre_producto,
    p.categoria
FROM productos p
WHERE NOT EXISTS (
    SELECT 1
    FROM detalle_orden d
    JOIN ordenes o
        ON d.orden_id = o.orden_id
    WHERE d.producto_id = p.producto_id
      AND o.estado = 'completada'
)
ORDER BY p.producto_id;


-- =========================================================
-- 9. Ranking de clientes por gasto total
-- Objetivo: priorizar clientes según su contribución al ingreso
-- =========================================================
WITH gasto_clientes AS (
    SELECT
        c.cliente_id,
        c.nombre,
        SUM(p.precio * d.cantidad) AS gasto_total
    FROM clientes c
    JOIN ordenes o
        ON c.cliente_id = o.cliente_id
    JOIN detalle_orden d
        ON o.orden_id = d.orden_id
    JOIN productos p
        ON d.producto_id = p.producto_id
    WHERE o.estado = 'completada'
    GROUP BY c.cliente_id, c.nombre
)
SELECT
    cliente_id,
    nombre,
    gasto_total,
    RANK() OVER (ORDER BY gasto_total DESC) AS ranking_gasto
FROM gasto_clientes
ORDER BY ranking_gasto;


-- =========================================================
-- 10. Participación porcentual de ventas por categoría
-- Objetivo: entender la concentración del negocio por segmento
-- =========================================================
WITH ventas_categoria AS (
    SELECT
        p.categoria,
        SUM(p.precio * d.cantidad) AS ventas_totales
    FROM detalle_orden d
    JOIN productos p
        ON d.producto_id = p.producto_id
    JOIN ordenes o
        ON d.orden_id = o.orden_id
    WHERE o.estado = 'completada'
    GROUP BY p.categoria
),
total_ventas AS (
    SELECT
        SUM(ventas_totales) AS total_general
    FROM ventas_categoria
)
SELECT
    vc.categoria,
    vc.ventas_totales,
    ROUND((vc.ventas_totales * 100.0 / tv.total_general), 2) AS participacion_porcentual
FROM ventas_categoria vc
CROSS JOIN total_ventas tv
ORDER BY participacion_porcentual DESC;