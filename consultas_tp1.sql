SELECT * FROM productos
WHERE precio > 10000;
SELECT * FROM clientes
WHERE email LIKE '%@gmail.com';
SELECT * FROM productos
WHERE nombre LIKE '%Notebook%';
SELECT * FROM productos
WHERE stock BETWEEN 5 AND 20;

SELECT p.id AS pedido_id, c.nombre, c.apellido, p.fecha
FROM pedidos p
INNER JOIN clientes c ON p.cliente_id = c.id;
SELECT pr.nombre AS producto, pr.precio, c.nombre AS categoria
FROM productos pr
LEFT JOIN categorias c ON pr.categoria_id = c.id;
SELECT pr.nombre AS producto, dp.cantidad
FROM detalle_pedido dp
INNER JOIN productos pr ON dp.producto_id = pr.id;
SELECT c.nombre, c.apellido, SUM(dp.cantidad) AS total_productos
FROM clientes c
INNER JOIN pedidos p ON c.id = p.cliente_id
INNER JOIN detalle_pedido dp ON p.id = dp.pedido_id
GROUP BY c.id, c.nombre, c.apellido;

