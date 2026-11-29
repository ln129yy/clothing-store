USE clothing_store;

-- A1 JOIN 分類，WHERE 篩選上衣，ORDER BY DESC 由高到低。
SELECT p.product_name, p.price FROM clothing p JOIN categories c ON p.category_id=c.category_id WHERE c.category_name='上衣' ORDER BY p.price DESC, p.product_id;

-- A2 JOIN 品牌，同時符合品牌名稱與價格條件。
SELECT p.product_id, p.product_name, p.price FROM clothing p JOIN brands b ON p.brand_id=b.brand_id WHERE b.brand_name='Urban Leaf' AND p.price>1000 ORDER BY p.product_id;

-- A3 連接顧客、已完成訂單和訂單明細，DISTINCT 去除重複姓名。
SELECT DISTINCT c.customer_name FROM customers c JOIN orders o ON c.customer_id=o.customer_id JOIN order_items i ON o.order_id=i.order_id WHERE o.status='已完成' ORDER BY c.customer_name;

-- A4 從 2025 年銷售集合，排除 2026 年存在已完成銷售的同一商品，NOT EXISTS 實作差集。
SELECT DISTINCT i.product_id FROM order_items i JOIN orders o ON i.order_id=o.order_id WHERE o.status='已完成' AND o.order_date >= '2025-01-01' AND o.order_date < '2026-01-01' AND NOT EXISTS (SELECT 1 FROM order_items i2 JOIN orders o2 ON i2.order_id=o2.order_id WHERE i2.product_id=i.product_id AND o2.status='已完成' AND o2.order_date >= '2026-01-01' AND o2.order_date < '2027-01-01') ORDER BY i.product_id;

-- A5 LIKE 搭配兩側百分比符號，找包含外套的名稱。
SELECT p.product_name, b.brand_name, p.price FROM clothing p JOIN brands b ON p.brand_id=b.brand_id WHERE p.product_name LIKE '%外套%' ORDER BY p.product_id;

-- B1 GROUP BY 分類，COUNT 計算款數，HAVING 過濾群組，AVG 平均定價。
SELECT c.category_name, COUNT(*) AS product_count, ROUND(AVG(p.price),2) AS avg_price FROM categories c JOIN clothing p ON c.category_id=p.category_id GROUP BY c.category_id,c.category_name HAVING COUNT(*)>2 ORDER BY c.category_id;

-- B2 子查詢 MAX 求全表最高價，外層保留所有同價商品。
SELECT product_name, price FROM clothing WHERE price=(SELECT MAX(price) FROM clothing);

-- B3 LEFT JOIN 保留全部 60 件，CASE 僅累加已完成訂單的件數。
SELECT p.product_id, p.product_name, COALESCE(SUM(CASE WHEN o.status='已完成' THEN i.quantity ELSE 0 END),0) AS total_quantity FROM clothing p LEFT JOIN order_items i ON p.product_id=i.product_id LEFT JOIN orders o ON i.order_id=o.order_id GROUP BY p.product_id,p.product_name ORDER BY p.product_id;
