
-- Query 1: JOIN entre pedidos e clientes
SELECT 
    o.order_id,
    o.order_status,
    c.customer_state,
    o.order_purchase_timestamp
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
LIMIT 5;

-- Query 2: Filtro WHERE - pedidos cancelados
SELECT 
    order_id,
    customer_id,
    order_purchase_timestamp,
    order_status
FROM orders
WHERE order_status = 'canceled';

-- Query 3: GROUP BY - total de pedidos por estado
SELECT 
    c.customer_state,
    COUNT(o.order_id) AS total_pedidos
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_state
ORDER BY total_pedidos DESC;
