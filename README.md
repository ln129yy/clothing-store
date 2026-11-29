# Clothing Store 作業起始專案

## 1. 建立 TiDB Cloud (MySQL compatible)
建立 Starter instance，注意選 MySQL 相容而非 PostgreSQL。進入 SQL Editor；執行 `sql/01_create_import.sql`（一次即可），再執行 `02_verify.sql`。六表筆數應為 6/5/60/25/45/90。這個 SQL 已經從原始 Excel 轉換，不需要另匯入 CSV。勿重複匯入；出現 duplicate key 先確認資料已存在。

## 2. 完成 SQL 報告
`03_A_B_queries.sql` 每題分別執行並截圖。`04_C1_reservations.sql` 先執行建表與合法資料，再分開執行三個非法 INSERT 取得真實錯誤。TiDB CHECK 預設可能關閉，先 `SET GLOBAL tidb_enable_check_constraint = ON;`，且確認 `foreign_key_checks=1`。若無權設定或檢查不生效，請在 MySQL 8 執行同一建表（略過 TiDB 專用 SET GLOBAL）。C2 原題在 MySQL 8 執行 `01_create_import.sql` 後執行 `06_C2_MySQL_function.sql`，TiDB 用 `05_C2_TiDB_view.sql` 等價驗證；View 不是 Stored Function。`data/reference_results.txt` 是本機 SQLite 驗算參考，不能當成遠端截圖。

## 3. Colab
上傳 `ClothingDB_Colab.ipynb` 到 https://colab.research.google.com/；依序 Run。TiDB Connect 畫面的完整 Host/Port/User/Password 使用 getpass 輸入。建立資料庫後才可連入。執行完成後下載 notebook 並保留不含機密的結果。

## 4. GitHub
建立 public repository `clothing-store`，將本專案內容上傳（不是 ZIP 本身；不要多一層資料夾）。Pages：Settings > Pages > Deploy from a branch > main > /docs > Save。不要提交任何密碼、連線 URI、API key。原始資料是作業虛構資料；公開 repo 前仍可依老師要求決定是否上傳 CSV。

## 5. 圖片
目前未提供教師的 60 張圖片。請依 `data/image_mapping.csv` 的分類、商品名稱、顏色及 ID 將實際照片轉成 jpg 並上傳到 `docs/images/<category>/<product_id>.jpg`。不能只是改副檔名；要真的轉 JPEG。檢查圖片能透過 GitHub Pages 開啟，再修改 `sql/07_image_url_template.sql` 的帳號及 repo 名稱，執行 60 筆 UPDATE。或者使用 notebook 的圖片更新 cell。圖片未提供時，網站顯示缺圖提示，並非已完成照片配對。

## 6. Render API
連接 GitHub repository，新建 Web Service，選 Python，build command `pip install -r requirements.txt`，start command `gunicorn app:app`。Environment Variables: DB_HOST、DB_PORT、DB_USER、DB_PASSWORD（建議建立只讀帳號，僅授權 clothing、categories、brands 的 SELECT）。TLS 必須開啟；如果有 IP 限制，設定允許 Render 服務的連線來源。部署完成後開啟 `https://你的服務.onrender.com/api/products`，應顯示 60 筆 JSON。不要把 DB 密碼放進前端。將完整 API 網址填到 `docs/config.js` 的 `window.CLOTHING_API`，commit 至 GitHub。Pages 更新後開啟網站，測試搜尋、品牌、分類、排序以及全部商品照片。免費服務可能休眠，初次喚醒請耐心等候或重新整理。

## 7. 繳交
Word：商品網站網址、資料庫截圖、Colab ipynb、dashboard 截圖、GitHub 帳號網址。建議另附 repo 及 API 網址。Excel：學號_ClothingDB_HW1.docx 或 .pdf，包含資料庫建置、A1–A5、B1–B3、C1/C2 SQL 與真實結果截圖、C1 失敗錯誤與規則。務必先確認教師是否接受 C2 在 MySQL 8 單獨執行（TiDB 不支援 Stored Function）。

此專案未替你建立真實雲端服務，也未使用未提供的商品照片。你必須自行設定帳號、部署、驗證並截圖。
