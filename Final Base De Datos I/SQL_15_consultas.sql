/* Consulta 1: Que productos cuestan mas de $5.000?
usamos SELECT para solicitar la informacion que queremos ver (en este caso el nombre del producto y el precio final.
usamos FROM para seleccionar la tabla donde queres buscar, en este caso es PRODUCTO. 
filtramos con WHERE para buscar los precios mayores a 5.000
*/ 
SELECT nombre_producto, precio_final
FROM PRODUCTO
WHERE precio_final > 5000;

/* Consulta 2: Que pedidos entrego el delivery?
usamos SELECT para seleccionar las columnas donde queremos buscar la infmroacion.
usamos FROM para seleccionar la tabla donde buscar, en este caso PEDIDO.
usamos WHERE para buscar los pedidos asignados al delivery y AND para ver cuales entrego.
*/
SELECT num_pedido, fecha_pedido, estado_pedido, tipo_entrega
FROM PEDIDO
WHERE tipo_entrega = 'Delivery'
AND estado_pedido = 'Entregado';

/* Consulta 3: Que pedidos estan pendientes o en preparacion?
usamos SELECT para seleccionar las columnas donde queremos buscar la infmroacion.
usamos FROM para seleccionar la tabla donde buscar, en este caso PEDIDO.
usamos WHERE y OR para buscar los pedidos pendientes o en preparacion.
*/
SELECT num_pedido, fecha_pedido, estado_pedido, monto_total
FROM PEDIDO
WHERE estado_pedido = 'Pendiente'
OR estado_pedido = 'Preparación';

/* Consulta 4: Que pedidos se realizaron entre el 1 de junio y el 5 de junio del 2026?
usamos SELECT para seleccionar las columnas donde queremos buscar la info. 
usamos FROM para seleccionar la tabla donde buscar, en este caso PEDIDO.
usamos WHERE para filtrar las fechas y BETWEEN que sirve para buscar valores dentro de un rango establecido con AND. 
*/
SELECT num_pedido, fecha_pedido, hora_pedido, monto_total
FROM PEDIDO
WHERE fecha_pedido BETWEEN '2026-06-01' AND '2026-06-05';

/* Consulta 5: Que productos pertenecen a la categoria Pizza o Bebida?
usamos SELECT para seleccionar las columnas donde queremos buscar la info. 
usamos FROM para seleccionar la tabla donde buscar, en este caso PRODUCTO.
usamos WHERE e IN para filtrar los nombres de la categoria. 
(con IN podemos buscar varias opciones sin usar OR) 
*/
SELECT nombre_producto, categoria, precio_final
FROM PRODUCTO
WHERE categoria IN ('Pizza', 'Bebidas');

/* Consulta 6: Clientes que su apellido terminan en ez. 
usamos SELECT para seleccionar las columnas donde queremos buscar la info. 
usamos FROM para seleccionar la tabla donde buscar, en este caso CLIENTE.
usamos WHERE para filtrar y LIKE para buscar textos sin tener que escribir la palabra completa.
Otros ejemplos:
'M%'	Que empiece con M
'%ar%'	Que contenga ar
'A_'	A seguida de un solo carácter
*/
SELECT id_cliente, nombre, apellido, telefono
FROM CLIENTE
WHERE apellido LIKE '%ez';

/* Consulta 7: ¿Qué clientes no tienen un teléfono cargado?
usamos SELECT para seleccionar las columnas donde queremos buscar la infmroacion.
usamos FROM para seleccionar la tabla donde buscar, en este caso CLIENTE.
usamos WHERE para filtrar y IS NULL buscamos los registros donde el teléfono no tiene ningún valor registrado (IS NOT NULL → sí tiene algún valor).
*/
SELECT id_cliente, nombre, apellido
FROM CLIENTE
WHERE telefono IS NULL;

/*Consulta 8: ¿Cuáles son los productos, ordenados del más caro al más barato?
usamos SELECT para seleccionar las columnas donde queremos buscar la infmroacion.
usamos FROM para seleccionar la tabla donde buscar, en este caso PRODUCTO
usamos ORDER BY precio_final para ordenar los resultados utilizando el precio.
DESC: para orden descendente.
Si quisiéramos ordenar de menor a mayor, usaríamos ASC.
*/
SELECT nombre_producto, precio_final
FROM PRODUCTO
ORDER BY precio_final DESC;

/*Consulta 9: ¿Qué ingredientes tienen menos de 10 unidades de stock?
usamos SELECT para seleccionar las columnas donde queremos buscar la infmroacion.
usamos FROM para seleccionar la tabla donde buscar, en este caso STOCK_INGREDIENTE
usamos WHERE stock_actual < 10 para filtrar los ingredientes cuyo stock es inferior a 10.
*/
SELECT nombre_ingrediente, stock_actual, unidad_medida
FROM STOCK_INGREDIENTE
WHERE stock_actual < 10;

/*Consulta 10: ¿Qué pedidos tienen un monto total superior a $10.000?
usamos SELECT para seleccionar las columnas donde queremos buscar la infmroacion.
usamos FROM para seleccionar la tabla donde buscar, en este caso PEDIDO
usamos WHERE monto_total > 10000 para que solamente muestre los pedidos superiores a $10.000.
ORDER BY monto_total para ordenar por monto.
DESC: de mayor a menor
*/
SELECT num_pedido, fecha_pedido, monto_total
FROM PEDIDO
WHERE monto_total > 10000
ORDER BY monto_total DESC;

-- Consultas complejas

/* Consulta 11: Que pedidos realizo cada cliente?
usamos SELECT para seleccionar una columba especifica de una tabla. 
usamos FROM para partir desde la tabla CLIENTE y JOIN para unirla con la tabla PEDIDO.
usamos ON para relacionar las PK con las FK. 
*/
SELECT
    CLIENTE.nombre,
    CLIENTE.apellido,
    PEDIDO.num_pedido,
    PEDIDO.fecha_pedido,
    PEDIDO.monto_total
FROM CLIENTE
JOIN PEDIDO
    ON CLIENTE.id_cliente = PEDIDO.id_cliente;
    
    /* Consulta 12: Qué productos se incluyeron en cada pedido, qué cliente 
    lo realizó y qué empleado lo atendió?
    usamos SELECT para seleccionar una columba especifica de una tabla. 
	usamos FROM para partir desde la tabla PEDIDO y JOIN para unir las tablas CLIENTE, EMPLEADO, PRODUCTO
    Y DETALLE_PRODUCTO_PEDIDO.
	usamos ON para relacionar las PK con las FK. 
    */
    SELECT
    PEDIDO.num_pedido,
    CLIENTE.nombre,
    CLIENTE.apellido,
    EMPLEADO.nombre,
    PRODUCTO.nombre_producto,
    DETALLE_PEDIDO_PRODUCTO.cantidad_porcion
FROM PEDIDO
JOIN CLIENTE
    ON PEDIDO.id_cliente = CLIENTE.id_cliente
JOIN EMPLEADO
    ON PEDIDO.legajo_emp = EMPLEADO.legajo_emp
JOIN DETALLE_PEDIDO_PRODUCTO
    ON PEDIDO.num_pedido = DETALLE_PEDIDO_PRODUCTO.num_pedido
JOIN PRODUCTO
    ON DETALLE_PEDIDO_PRODUCTO.codigo_prod = PRODUCTO.codigo_prod;
    
    /* Consulta 13: Cuantos pedidos realizo cada cliente?
    usamos SELECT para seleccionar una columba especifica de una tabla. 
	usamos FROM para partir desde la tabla CLIENTE y LEFT JOIN para unir las tablas CLIENTE, PEDIDO(usamos LEFT JOIN para mantener a los clientes que no tienen pedido)
    usamos COUNT() para contar registros
    usamos AS para ponerle un nombre a la columna del resultado
    usamos GROUP BY para agrupar los registros que tienen algo en comun.
    */
    SELECT
    CLIENTE.id_cliente,
    CLIENTE.nombre,
    CLIENTE.apellido,
    COUNT(PEDIDO.num_pedido) AS cantidad_pedidos
FROM CLIENTE
LEFT JOIN PEDIDO
    ON CLIENTE.id_cliente = PEDIDO.id_cliente
GROUP BY
    CLIENTE.id_cliente,
    CLIENTE.nombre,
    CLIENTE.apellido;
    
    /*Consulta 14: ¿Qué clientes realizaron más de un pedido y cuánto gastaron en total?
	usamos SELECT para seleccionar una columba especifica de una tabla. 
	usamos FROM para partir desde la tabla CLIENTE y JOIN para unir las tablas PEDIDO
    usamos COUNT() para contar registros
    usamos SUM() para sumar valores numericos
    usamos AS para ponerle un nombre a la columna del resultado
    usamos GROUP BY para agrupar los registros que tienen algo en comun.
    usamos HAVING para filtrar los grupos despues de agrupar
    (No devuelve ningun resultado porque todos los clientes tienen un solo pedido)
    */
    SELECT
    CLIENTE.id_cliente,
    CLIENTE.nombre,
    CLIENTE.apellido,
    COUNT(PEDIDO.num_pedido) AS cantidad_pedidos,
    SUM(PEDIDO.monto_total) AS gasto_total
FROM CLIENTE
JOIN PEDIDO
    ON CLIENTE.id_cliente = PEDIDO.id_cliente
GROUP BY
    CLIENTE.id_cliente,
    CLIENTE.nombre,
    CLIENTE.apellido
HAVING COUNT(PEDIDO.num_pedido) > 1;

/*Consulta 15: ¿Qué productos tienen un precio final superior al promedio de todos los productos?
usamos SELECT para seleccionar una columba especifica de una tabla. 
usamos FROM para partir desde la tabla PRODUCTO
usamos SELECT AVG para obtener el promedio y AS para imprimirlo.
usamos WHERE para filtrar donde el precio final es mayor al promedio y comenzar la subconsulta
usamos AVG para obtener el promedio de todos los precio final
usamos FROM para partir desde PRODUCTO en la subconsulta.

*/
SELECT nombre_producto, precio_final,
(SELECT AVG(precio_final) FROM PRODUCTO) AS promedio
FROM PRODUCTO
WHERE precio_final > (
    SELECT AVG(precio_final)
    FROM PRODUCTO
);