USE clothing_store;
-- TiDB 不支援自訂 Stored Function；這是等價 View，不是原題要求的函數。
CREATE OR REPLACE VIEW brand_sales AS
SELECT b.brand_id, b.brand_name, COALESCE(SUM(CASE WHEN o.status='已完成' THEN i.quantity*i.unit_price ELSE 0 END),0) AS total_sales
FROM brands b LEFT JOIN clothing p ON b.brand_id=p.brand_id
LEFT JOIN order_items i ON p.product_id=i.product_id
LEFT JOIN orders o ON i.order_id=o.order_id
GROUP BY b.brand_id,b.brand_name;
SELECT brand_id, brand_name, total_sales FROM brand_sales WHERE total_sales>10000 ORDER BY total_sales DESC;
