USE clothing_store;
-- TiDB 專用：先以有權限帳號執行下一行（MySQL 8 不要執行此行）
SET GLOBAL tidb_enable_check_constraint = ON;
SET SESSION foreign_key_checks = 1;
CREATE TABLE IF NOT EXISTS stock_reservation (
  reservation_id INT AUTO_INCREMENT PRIMARY KEY,
  customer_id VARCHAR(10) NOT NULL,
  product_id VARCHAR(10) NOT NULL,
  reserve_date DATE NOT NULL,
  quantity INT NOT NULL,
  CONSTRAINT fk_res_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE CASCADE,
  CONSTRAINT fk_res_product FOREIGN KEY (product_id) REFERENCES clothing(product_id) ON DELETE CASCADE,
  CONSTRAINT uq_reservation UNIQUE (customer_id, product_id, reserve_date),
  CONSTRAINT chk_res_quantity CHECK (quantity BETWEEN 1 AND 4)
);
-- 第一次執行合法資料；已存在時勿重複執行。
INSERT INTO stock_reservation (customer_id,product_id,reserve_date,quantity) VALUES ('C001','P0001','2026-11-30',2),('C002','P0002','2026-11-30',3);
SELECT * FROM stock_reservation;
SHOW CREATE TABLE stock_reservation;

-- 以下三項請逐一選取執行並截圖真實錯誤，不要整份一起執行。
-- 重複預留（UNIQUE）
INSERT INTO stock_reservation (customer_id,product_id,reserve_date,quantity) VALUES ('C001','P0001','2026-11-30',1);

-- 數量為6（CHECK）
INSERT INTO stock_reservation (customer_id,product_id,reserve_date,quantity) VALUES ('C001','P0002','2026-11-30',6);

-- 商品不存在（FOREIGN KEY）
INSERT INTO stock_reservation (customer_id,product_id,reserve_date,quantity) VALUES ('C001','P9999','2026-11-30',1);
