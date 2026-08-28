--consulta 1 resumen mensual - agrupamos por mes de fecha_venta y calculamos totales

SELECT 
    DATEPART (MONTH, fecha_venta) AS mes,
    SUM(cantidad * precio_unitario) AS total_facturado,
    COUNT(*) AS cantidad_pedidos,
    AVG(cantidad * precio_unitario) AS ticket_promedio
FROM ventas
GROUP BY DATEPART (MONTH, fecha_venta)
ORDER BY mes;

--consulta 2 - Ranking de productos

SELECT 
    id_producto,
    SUM(cantidad) AS unidades_vendidas,
    SUM(cantidad * precio_unitario) AS total_generado
FROM ventas
GROUP BY id_producto
ORDER BY total_generado DESC
LIMIT 5;

--Aquí veremos que la Laptop Pro 15 (id_producto=1) y el Monitor 4K (id_producto=3) estarán arriba del ranking por su alto precio.

--consulta 3 - clientes recurrentes

SELECT 
    id_cliente,
    COUNT(*) AS cantidad_pedidos,
    SUM(cantidad * precio_unitario) AS total_gastado
FROM ventas
GROUP BY id_cliente
HAVING COUNT(*) > 1
ORDER BY cantidad_pedidos DESC;

-- consulta 4 — Meses por encima/por debajo del promedio

WITH facturacion_mensual AS (
    SELECT 
        DATEPART(MONTH FROM fecha_venta) AS mes,
        SUM(cantidad * precio_unitario) AS total_facturado
    FROM ventas
    GROUP BY DATEPART(MONTH FROM fecha_venta)
)
SELECT 
    mes,
    total_facturado,
    CASE 
        WHEN total_facturado > (SELECT AVG(total_facturado) FROM facturacion_mensual) 
            THEN 'Por encima'
        ELSE 'Por debajo'
    END AS comparacion_promedio
FROM facturacion_mensual
ORDER BY mes;

-- Hallazgos:
-- 1. El producto Laptop Pro 15 concentra la mayor facturación del mes.
-- 2. María López y Carlos Ruiz aparecen como clientes recurrentes.
-- 3. Marzo fue el único mes registrado, con un ticket promedio cercano a $500.
