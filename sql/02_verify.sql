USE clothing_store;
SHOW TABLES;
SELECT 'categories' AS table_name, COUNT(*) AS row_count FROM categories
UNION ALL
SELECT 'brands' AS table_name, COUNT(*) AS row_count FROM brands
UNION ALL
SELECT 'clothing' AS table_name, COUNT(*) AS row_count FROM clothing
UNION ALL
SELECT 'customers' AS table_name, COUNT(*) AS row_count FROM customers
UNION ALL
SELECT 'orders' AS table_name, COUNT(*) AS row_count FROM orders
UNION ALL
SELECT 'order_items' AS table_name, COUNT(*) AS row_count FROM order_items;
SELECT * FROM clothing ORDER BY product_id LIMIT 10;
SHOW CREATE TABLE clothing;
SHOW CREATE TABLE orders;
SHOW CREATE TABLE order_items;
