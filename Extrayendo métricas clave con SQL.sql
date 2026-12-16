USE Ventas_Tech_DB
GO

SELECT *
FROM Ventas

SELECT
MONTH(fecha_venta) AS MES,
SUM (cantidad * precio_unitario) AS total_facturado,
COUNT (*) AS cantidad_pedidos,
AVG (cantidad*precio_unitario) AS ticket_promedio
FROM ventas
GROUP BY MONTH(fecha_venta);

SELECT TOP 5
ID_Producto,
SUM (Cantidad) AS Unidades_Vendidas,
SUM (Cantidad*precio_unitario) AS Total_Facturado
FROM Ventas
GROUP BY ID_Producto
ORDER BY Total_Facturado DESC;

SELECT
ID_Cliente,
COUNT (*) AS Cantidad_Pedidos,
SUM (Cantidad*Precio_unitario) AS Total_Gastado
FROM Ventas
GROUP BY ID_Cliente
HAVING COUNT (*) >1;

WITH Productos AS (
SELECT ID_Producto,
SUM(Cantidad * Precio_unitario) AS Total_Facturado
FROM ventas
GROUP BY ID_Producto
)
SELECT ID_Producto, Total_Facturado,
CASE WHEN Total_Facturado > (
SELECT AVG(Total_Facturado)
FROM Productos
)
THEN 'Por encima'
ELSE 'Por debajo'
END AS Comparacion_Promedio
FROM Productos;

--HALLAZGOS DEL ANÁLISIS

-- 1. Durante marzo se facturaron $6.444, con 10 pedidos
-- y un ticket promedio de $644,40.

-- 2. El producto 1 fue el que más facturó, con $3.600,
-- seguido del producto 3, con $1.350.

-- 3. Los 5 clientes realizaron 2 pedidos cada uno.
-- El cliente 1 fue el que más gastó, con $2.640.