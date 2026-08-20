SELECT 
    CONCAT(first_name, ' ', last_name) AS nombre_completo,
    email,
    city
FROM clients;

SELECT *
FROM products
WHERE stock < 20
ORDER BY stock ASC;

SELECT *
FROM products
WHERE brand IN ('Truper', 'Bosch');

SELECT *
FROM clients
WHERE last_name LIKE 'Pe%';

SELECT *
FROM orders
WHERE status = 'PAID'
  AND created_at BETWEEN '2025-05-01 00:00:00' AND '2025-05-31 23:59:59';

SELECT 
    sku,
    name,
    price
FROM products
ORDER BY price DESC
LIMIT 8;

SELECT *
FROM clients
WHERE city = 'Santo Domingo'
  AND created_at > '2024-12-01';

SELECT *
FROM orders
WHERE shipping_cost > 5
ORDER BY shipping_cost DESC;

SELECT *
FROM products
WHERE rating >= 4.6
  AND stock >= 15;

SELECT 
    id,
    name,
    price AS precio_base,
    ROUND(price * 1.18, 2) AS precio_con_itbis
FROM products;

SELECT *
FROM orders
WHERE discount > 0;

SELECT 
    id AS order_id,
    discount,
    shipping_cost,
    ABS(discount - shipping_cost) AS diferencia_absoluta
FROM orders;

SELECT *
FROM products
ORDER BY created_at DESC;

SELECT 
    city,
    COUNT(*) AS total_clientes
FROM clients
GROUP BY city;

SELECT 
    brand,
    COUNT(*) AS total_productos
FROM products
GROUP BY brand
ORDER BY total_productos DESC;

SELECT 
    c.id AS category_id,
    c.name AS category_name,
    ROUND(AVG(p.rating), 2) AS promedio_rating
FROM categories c
INNER JOIN products p ON c.id = p.category_id
GROUP BY c.id, c.name;

SELECT 
    c.id AS category_id,
    c.name AS category_name,
    SUM(p.stock) AS stock_total
FROM categories c
INNER JOIN products p ON c.id = p.category_id
GROUP BY c.id, c.name
ORDER BY stock_total DESC;

SELECT 
    status,
    COUNT(*) AS total_ordenes
FROM orders
GROUP BY status;