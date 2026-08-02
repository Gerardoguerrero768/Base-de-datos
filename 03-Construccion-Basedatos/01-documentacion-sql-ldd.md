# Construccion de Base de Datos con SQL - LDD

SQL (Structured Query Lenguaje) se divide en cinco grandes categorias:

1. **DDL (Data Definition Languaguaje).**
2. **DML (Data Manipulation Languaje).**
3. **DQL (Data Query Languaje).**
4. DCL (Data Control Languaje).
5. TCL (Transaction Control Languaje).

## SQL-DDL

**Lenguaje de Definicion de Datos**

Se utiliza para **crear y modificar la estructura** de una base de datos.


Con DDL Trabajamos sobre los objetos de la base de datos:

- Base de datos.
- Tablas.
- Vistas.
- Indices.
- Restricciones.
- Esquemas.
- Store procedures.
- trigger.
- functions.

**Comnados principales**

| Comando | Función |
| :--- | :--- |
| CREATE | Crea objetos |
| ALTER | Modificar objetos |
| DROP | Eliminar objetos |
| TRUNCATE | Vaciar una tabla |

## SQL-DML

**Lenguaje de Manipulacion de Datos**

Sirve para **Trabajar con la informacion almacenada**

Aqui no cambia la estructura, sino los registros

**Comandos principales**

| Comando | Función |
| :--- | :--- |
| INSERT | Insertar Registros |
| UPDATE | Actualizar Registros |
| DELETE | Eliminar Registros |

## SQL-DQL

**Lenguaje de Consulta de Datos**

Su funcion es **Consultar información**

**Comando principal**

| Comando | Función |
| :--- | :--- |
| SELECT | Consultar información |

Generalmente se combina con:

- WHERE
- ORDER BY
- GROUP BY
- HAVING
- JOIN (LEFT, RIGHT, INNER, CROSS Y FULL)
- DISTINCT
- TOP / LIMIT
- Funciones de Agregado (SUM, AVG, MAX, MIN, COUNT)
- Funciones de Ventana (window function)

## Nomenclatura snake_case

**snake_case** es la convencion mas recomendada de ahora si se busca una nomenclatura moderna, portable y alineada con buenas practicas en distintos motores de base de datos.

La razon es que funciona de forma consistente en **SQLServer, Mysql** y especialmente en **postgresSQL**. Con snake_case se evita problemas de mayusculas y se hacen las consultas sean legibles.

**Estandar de construcción:**

| Objeto | Convencion | Ejemplo |
| :--- | :--- | :--- |
| Base de Datos | snake_case | control_escolar |
| Esquema | snake_case | ventas, rh, seguridad |
| Tabla | Singular en snake_case | cliente, pedido, detalle_pedido |
| Columna | snake_case | cliente_id, fecha_registro, nombre, correo_electronico |
| PK | <tabla>_id | cliente_id, categoria_id |
| FK | Igual que la PK referenciada | cliente_id, producto_id |
| Tabla Puente | <tabla1>_<tabla2> | alumno_curso, provedor_producto |


**Nombrar las restricciones**

- pk_cliente
- fk_pedido_cliente -> pk_tablaorigen_tablareferenciada
- uq_cliente_correo_electronico
- ck_producto_precio
- df_cliente_actico

## Alter Table


Permite modificar una tabla existente

- Agregar columnas 
- Eliminar columnas
- Modificar columnas
- Agregar restricciones
- Eliminar restricciones