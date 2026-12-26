-- =========================================================
-- Entregable M4: Consultas SQL de negocio
-- Base de datos: Ventas_Tech_DB
-- Motor SQL: SQL Server (SSMS)
-- Autor: [Grace]
-- =========================================================

USE Ventas_Tech_DB;
GO

-- ---------------------------------------------------------
-- CONSULTA 1: Resumen ejecutivo mensual
-- ¿Cuánto se facturó, cuántas ventas/pedidos hubo y cuál
-- fue el ticket promedio en cada mes?
-- ---------------------------------------------------------

SELECT
    MONTH(fecha_venta) AS mes,
    SUM(cantidad * precio_unitario) AS total_facturado,
    COUNT(*) AS cantidad_pedidos,
    AVG(cantidad * precio_unitario) AS ticket_promedio
FROM ventas
GROUP BY MONTH(fecha_venta)
ORDER BY mes;


-- ---------------------------------------------------------
-- CONSULTA 2: Ranking de productos
-- Muestra los 5 productos que generaron mayor facturación,
-- junto con las unidades vendidas.
-- ---------------------------------------------------------

SELECT TOP 5
    id_producto,
    SUM(cantidad) AS unidades_vendidas,
    SUM(cantidad * precio_unitario) AS total_facturado
FROM ventas
GROUP BY id_producto
ORDER BY total_facturado DESC;


-- ---------------------------------------------------------
-- CONSULTA 3: Clientes recurrentes
-- Muestra los clientes que realizaron más de un pedido,
-- la cantidad de pedidos y el total que gastaron.
-- ---------------------------------------------------------

SELECT
    id_cliente,
    COUNT(*) AS cantidad_pedidos,
    SUM(cantidad * precio_unitario) AS total_gastado
FROM ventas
GROUP BY id_cliente
HAVING COUNT(*) > 1
ORDER BY cantidad_pedidos DESC, total_gastado DESC;


-- ---------------------------------------------------------
-- CONSULTA 4: Productos por encima o por debajo del promedio
-- Primero se calcula la facturación de cada producto.
-- Después se calcula el promedio de esos totales y se compara
-- cada producto contra ese promedio.
-- ---------------------------------------------------------

WITH facturacion_por_producto AS (
    SELECT
        id_producto,
        SUM(cantidad * precio_unitario) AS total_facturado
    FROM ventas
    GROUP BY id_producto
)
SELECT
    id_producto,
    total_facturado,
    CASE
        WHEN total_facturado > promedio.promedio_facturacion
            THEN 'Por encima'
        ELSE 'Por debajo'
    END AS comparacion_promedio
FROM facturacion_por_producto
CROSS JOIN (
    SELECT AVG(total_facturado) AS promedio_facturacion
    FROM facturacion_por_producto
) AS promedio
ORDER BY total_facturado DESC;


-- =========================================================
-- BLOQUE DE CIERRE: 3 HALLAZGOS
-- Revisando los datos cargados en M3 se observa lo siguiente:
--
-- 1. La facturación total de marzo de 2024 fue de $6.444,
--    distribuida en 10 pedidos. El ticket promedio fue $644,40.
--
-- 2. El producto 1 fue el de mayor facturación, con $3.600.
--    Representa aproximadamente el 55,86% de la facturación total.
--
-- 3. Todos los clientes (IDs 1 al 5) realizaron 2 pedidos cada uno.
--    El cliente 1 tuvo el mayor gasto acumulado, con $2.640.
--
-- Nota: Los importes y hallazgos corresponden a los datos de
-- ejemplo incluidos en el archivo de creación de la base de datos.
-- =========================================================
