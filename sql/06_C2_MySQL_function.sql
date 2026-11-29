-- 僅在 MySQL 8（例如 Workbench 或 MySQL CLI）執行，先匯入 01。
USE clothing_store;
DROP FUNCTION IF EXISTS total_sales;
DELIMITER $$
CREATE FUNCTION total_sales(p_brand_id INT)
RETURNS DECIMAL(18,2)
READS SQL DATA
BEGIN
  DECLARE result DECIMAL(18,2);
  SELECT COALESCE(SUM(i.quantity*i.unit_price),0) INTO result
  FROM clothing p JOIN order_items i ON p.product_id=i.product_id
  JOIN orders o ON i.order_id=o.order_id
  WHERE p.brand_id=p_brand_id AND o.status='已完成';
  RETURN result;
END$$
DELIMITER ;
SELECT brand_id, brand_name, total_sales(brand_id) AS total_sales
FROM brands WHERE total_sales(brand_id)>10000 ORDER BY total_sales DESC;
