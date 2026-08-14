/*================================================
DQL (Date Query Lenguaje) en SQLServer

Archivo: 06-filtrado-registros-where.sql

Descripcion: Se recuperan unicamente las filas que cumplen determinadas condiciones mediante la 
clausula where 
 
Orden sintactico de la consulta
SELECT / TOP / DISTINC
FEOM
JOINS/ON
WHERE
GROUP BY
HAVING 
ORDER BY


Orden de ejecucion

FROM / JOINS(INNER LEFT RIGH CROOS)


================================================*/

/*================================================================================================
Sintaxis

SELECT
	columna_1,
	columna_2,
	columna_n
FROM nombre_tabla
WHERE condicion;

Nota: la condicion puede ser relacional y a combinacion de esta logica.
Nota: El SELECT no filtra registros.

================================================================================================*/

USE comercial_db;
GO


--Seleccionar el producto cuyo precio es $200
SELECT
	p.codigo AS [Codigo],
	p.nombre AS [Producto],
	p.precio AS [Precio]
FROM productos AS p
WHERE precio = 200;
GO

SELECT COUNT(*)
FROM productos;

--Selecionar el cliente cuyo identificador es 25

SELECT 
	c.id_cliente,
	CONCAT (c.nombre, '',
			c.apellido_paterno,
			c.apellido_materno) AS nombre_completo,
	c.correo
FROM clientes AS c
WHERE c.id_cliente = 25;
GO

-- C

SELECT 
	c.nombre AS [Categoria]
FROM categorias AS c
WHERE c.nombre = 'Cómputo';
GO

--Seleccionar los datos del cliente con nombre Cliente1
SELECT 
	c.id_cliente,
	CONCAT (c.nombre, '',
			c.apellido_paterno,
			c.apellido_materno) AS nombre_completo,
	c.correo
FROM clientes AS c
WHERE c.nombre = 'Cliente1';
GO

--Seleccionar los datos del empleado que no pertenezcan al departamento 1
SELECT 
	e.nombre,
	e.id_empleado,
	e.id_departamento,
	e.salario
FROM empleados AS e
WHERE e.id_departamento = 1;
GO

--Seleccionar los datos de los productos donde el precio sea superior a 400
SELECT 
	p.id_producto,
	p.nombre,
	p.id_categoria,
	p.precio
FROM productos AS p
WHERE p.precio = 400;
-- Seleccionar los datos de los productos con existencia critica inferior 10 unidades
SELECT 
	p.id_producto,
	p.nombre,
	p.id_categoria,
	p.precio
FROM productos AS p
WHERE p.existencia = 10;
--Seleccionar los datos de los empleados donde su salario sea de 30,000 en adelante
SELECT 
	e.nombre,
	e.id_empleado,
	e.id_departamento,
	e.salario
FROM empleados AS e
WHERE e.salario >= 30000;
GO


--Seleccionar los datos de los productos donde sus precios sean de 10 o menos

SELECT 
	p.id_producto,
	p.nombre,
	p.id_categoria,
	p.precio
FROM productos AS p
WHERE p.existencia =  10;

--Comparacion de fechas
--Las fechas deben escribirse entre comillas simples
--Se recomienda el formato AAAA-MM-DD

--Seleccionar los datos de las ventas realizadas el 24 de diciembre de 2025
SELECT 
	v.id_venta,
	v.id_venta,
	v.id_cliente,
	v.id_empleado
FROM ventas AS v
WHERE fecha = '2025-12-24'
GO

--Seleccionar los datos de las ventas realizadas en los meses de abril
SELECT 
	v.id_venta,
	v.id_venta,
	v.fecha,
	YEAR (v.fecha) AS [año],
	MONTH (v.fecha) AS [mes],
	DAY (v.fecha) AS [dia],
	v.id_cliente,
	v.id_empleado
FROM ventas AS v
WHERE MONTH (fecha) = 4;
GO

--Seleccionar todas las ventas anteriores al primero de febrero de 2025
SELECT 
	v.id_venta,
	v.id_venta,
	v.fecha,
	YEAR (v.fecha) AS [año],
	MONTH (v.fecha) AS [mes],
	DAY (v.fecha) AS [dia],
	v.id_cliente,
	v.id_empleado
FROM ventas AS v
WHERE fecha < '2025-02-1';
GO

--Seleccionar las ventas anteriores al primero de febrero de 2025


--DISTINCT
--quita elmentos repeidos de una combinacion de columnas
--Muestra los sexos de los clientes

SELECT  
	sexo
FROM CLIENTES AS c;
GO

SELECT  DISTINCT
	id_ciudad
FROM CLIENTES;
GO

SELECT COUNT(*)
FROM ciudades;
GO


SELECT DISTINCT
cu.nombre
FROM ciudades AS c
INNER JOIN ciudades AS cu
ON c.id_ciudad = cu.id_ciudad;
GO

--Seleccionar los descuentos unicos de las ventas

SELECT DISTINCT
	dv.descuento
FROM detalle_ventas AS dv
ORDER BY dv.descuento DESC;
GO


SELECT DISTINCT
	p.id_categoria,
	p.id_proveedor
FROM productos AS p;
GO

--TOP 
--Limita la cantidad de filas de vueltas por una consulta

SELECT TOP (10)
	dv.id_venta,
	dv.precio,
	dv.cantidad,
	dv.descuento
FROM detalle_ventas AS DV
GO

--Porcentaje
SELECT top (10) PERCENT
	dv.id_venta,
	dv.precio,
	dv.cantidad,
	dv.descuento
FROM detalle_ventas AS DV
GO


--Seleccionar las ventas anteriores al primero de febrero de 2025 ()
--FROM ventas AS v
--WHERE v.fecha = '2025-02-01';



--Seleccionar los datos de los productos
--Mostrando el codigo y el valor del inventario, donde el valor del inventario debe ser mayor a 50000

SELECT 
	p.codigo AS codigos_producto,
	p.existencia AS existencia,
	p.precio AS precio,
	(p.precio * p.existencia) AS valor_inventario
FROM productos AS p
WHERE (p.precio * p.existencia) > 50000;
GO

--Mostrar los productos con precio que este entre $200 y $300

SELECT 
	p.codigo AS codigos_producto,
	p.existencia AS existencia,
	p.precio AS precio,
	(p.precio * p.existencia) AS valor_inventario
FROM productos AS p
WHERE precio >= 200 AND precio <= 300;
GO


--INSTRUCCION BETWEEN
SELECT 
	p.codigo AS codigos_producto,
	p.existencia AS existencia,
	p.precio AS precio,
	(p.precio * p.existencia) AS valor_inventario
FROM productos AS p
WHERE precio BETWEEN 200 AND 300;
GO

-- OPERADOR BETWEEN
-- Permite comprobar si un valor se encuentra dentro de un rango inclusivo

/*==================================================================
WHERE columna BETWEEN limite_inferior AND limite_superior
====================================================================*/

-- Mostrar empleados con salario entre $15,000 y $20,000, incluyendo ambos limites

SELECT
    e.id_empleado,
    e.nombre,
    e.salario
FROM empleados AS e
WHERE salario BETWEEN 15000 AND 20000
ORDER BY 3 DESC;

SELECT
    e.id_empleado,
    e.nombre,
    e.salario
FROM empleados AS e
WHERE e.salario>=15000
      AND
      e.salario<=20000;

-- Mostrar los productos que los precios esten en el rango de 100 y 200
SELECT
    p.codigo,
    p.nombre,
    p.precio,
    p.existencia
FROM productos AS p
WHERE p.precio BETWEEN 100 AND 200;
-- Mostrar las ventas del 1 de enero de 2025 al 10 de enero de 2025
SELECT
    v.id_venta AS [numero_venta],
    v.id_cliente AS [cliente],
    v.id_empleado AS [vendedor],
    v.fecha AS [fecha_venta],
    UPPER(FORMAT(v.fecha, 'MMMM', 'es-ES')) AS [mes_venta],
    UPPER(FORMAT(v.fecha, 'dddd', 'es-ES')) AS [dia_venta],
    DATEPART(YEAR, v.fecha) AS [año_venta]
FROM ventas AS v
WHERE v.fecha BETWEEN '2025-01-01' AND '2025-01-10'
ORDER BY [cliente] ASC;

-- Mostrar los productos que su rango de precios no este entre 100 y 400

SELECT
    p.codigo,
    p.nombre,
    p.precio,
    p.existencia
FROM productos AS p
WHERE p.precio NOT BETWEEN 100 AND 400;

-- OPERADOR IN
-- permite comparar una columna con una lista de valores

/*==================================================================
WHERE columna IN (valor_1, valor_2, valor_3)
====================================================================*/

-- Mostrar productos pertenecientes a las categorias 1,7 o 12

SELECT
    p.codigo,
    p.nombre,
    p.precio,
    p.existencia,
    p.id_categoria
FROM productos AS p
WHERE p.id_categoria IN (1,7,12)
ORDER BY p.id_categoria;


SELECT
    p.codigo,
    p.nombre,
    p.precio,
    p.existencia,
    p.id_categoria
FROM productos AS p
WHERE p.id_categoria  = 1
      OR p.id_categoria = 7
      OR p.id_categoria = 12
ORDER BY p.id_categoria;

-- Mostrar todos los productos que no pertenecen a la categoria 1, 7 o 12

SELECT
    p.codigo,
    p.nombre,
    p.precio,
    p.existencia,
    p.id_categoria
FROM productos AS p
WHERE p.id_categoria NOT IN (1,7,12)
ORDER BY p.id_categoria;

/* =========================================================== TODO: OPERADOR LIKE ===========================================================

	Permite buscar patrones de valores de texto

	Sintaxis
	
	WHERE columna LIKE 'patron';
	
	Los patrones pueden contener comodines;
	
	Comodin				  Significado
		%			Cero, uno o varios valores
		-			Exactamente un caracter
	  [abc]			Un caracter incluido en la lista
	  [a-f]			Un caracter incluido en el rango
	  [^abc]		Un caracter no incluido en la lista
	  
======================================================================================================================*/


-- Comodin %
-- El simbolo % representa cualquier cantidad de caracteres, incluyendo cero caracteres

-- Comienza
-- WHERE nombre LIKE 'Cliente%'
-- Valores que comienza con cliente

-- Termina 
-- WHERE correo LIKE '%mail.com'
-- Valores que terminan con mail.com

-- Contiene
-- WHERE nombre LIKE '%a%'
-- Valores que contienen el caracter a en cualquier posición

--Buscar codigos de productos que comiencen con P001

SELECT 
	p.codigo,
	p.nombre,
	p.precio
FROM productos AS p
WHERE p.codigo LIKE 'P001%';

--Buscar los correos de los clientes que terminen exactamente con 10@mail.com

SELECT 
	c.id_cliente,
	c.nombre,
	c.apellido_materno,
	c.apellido_paterno,
	c.correo
FROM clientes AS c
WHERE c.correo LIKE '%10@mail.com';

--Mostrar los nombres de los productos que contienen el caracter 1

SELECT 
	p.codigo,
	p.nombre,
	p.precio
FROM productos AS p
WHERE p.nombre LIKE '%1%';


--Comodin de un caracter
--El guion bajo _ representa extactamente un caracter

--Mostrar los codigos con P000 y exactamente un caracter adicional

SELECT 
	p.codigo,
	p.nombre,
	p.precio
FROM productos AS p
WHERE p.codigo LIKE 'P000_';

SELECT 
	p.codigo,
	p.nombre,
	p.precio
FROM productos AS p
WHERE p.codigo LIKE 'P000%';

--Patrones con corchetes 

SELECT 
	p.codigo,
	p.nombre,
	p.precio
FROM productos AS p
WHERE p.codigo LIKE 'P000[1-5]';

SELECT 
	p.codigo,
	p.nombre,
	p.precio
FROM productos AS p
WHERE p.codigo LIKE 'P000[^1-5]';

-- BUSCAR un guin bajo literal

--En LIKE, _ es un comodin
-- Las ciudades de esta base de datos, contienen guines bajos, por ejemplo:

-- Ciudad_1_1
--Para buscar un guion bajo literal mediante corchetes se puede utilizar lo siguente:

SELECT *
FROM ciudades;
WHERE nombre LIKE '%[_]%'; --Significa un caracter de guion bajo literal