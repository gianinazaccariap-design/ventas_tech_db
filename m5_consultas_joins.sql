USE Ventas_Tech_DB1;

-- ============================================================
-- Módulo 5 - Cruzando tablas para enriquecer el análisis
-- Entregable: Consultas con JOINs y UNION ALL
-- ============================================================

-- Consulta 1 — Vista base del proyecto (INNER JOIN)
-- Objetivo: obtener una vista enriquecida con ventas + cliente + producto + dimensiones

SELECT 
    v.fecha_venta,
    v.id_clientes,
    c.nombre AS nombre_cliente,
    c.email,
    c.segmento,
    v.id_productos,
    p.nombre_producto,
    p.categoria,
    v.cantidad,
    v.precio_unitario,
    (v.cantidad * v.precio_unitario) AS total_venta,
    r.nombre_region
FROM ventas v
INNER JOIN clientes c ON v.id_cliente = c.id_cliente
INNER JOIN productos p ON v.id_producto = p.id_producto
INNER JOIN regiones r ON c.id_region = r.id_region;

-- ============================================================

-- Consulta 2 — Clientes sin ventas (LEFT JOIN + IS NULL)
-- Objetivo: identificar clientes registrados que nunca compraron

SELECT 
    c.nombre,
    c.email,
    c.fecha_registro
FROM clientes c
LEFT JOIN ventas v ON c.id_clientes = v.id_clientes
WHERE v.id_clientes IS NULL;

-- ============================================================

-- Consulta 3 — Productos sin ventas (LEFT JOIN + IS NULL)
-- Objetivo: identificar productos del catálogo sin movimiento
SELECT 
    p.nombre_producto,
    p.categoria,
    p.precio
FROM productos p
LEFT JOIN ventas v ON p.id_productos = v.id_productos
WHERE v.id_productos IS NULL;

-- ============================================================

-- Consulta 4 — Consolidado por canal (UNION ALL)
-- Objetivo: generar un total de ventas por origen (ejemplo: Online vs Presencial)
SELECT 
    v.fecha_venta,
    (v.cantidad * v.precio_unitario) AS total,
    'Online' AS canal
FROM ventas v
WHERE v.origen = 'web'

UNION ALL

SELECT 
    v.fecha_venta,
    (v.cantidad * v.precio_unitario) AS total,
    'Presencial' AS canal
FROM ventas v
WHERE v.origen = 'tienda'

GROUP BY canal;