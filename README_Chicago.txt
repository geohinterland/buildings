World Building Age V5 · 芝加哥增量更新（10 城市）

部署：先備份 GitHub 原有頂層檔案。解壓本 ZIP，將 index.html、core.html、app.js 覆蓋到原 GitHub 專案根目錄；palette.js 與 Start_Local_Server.bat 為原檔，未改動，可保留。
將 data/chicago/ 整個資料夾加入現有 data/ 下，其他城市資料夾不要刪除或替換。這個 ZIP 不包含既有九座城市的資料。
GitHub Pages 完成部署後從原網址選擇「芝加哥 Chicago」，亦可使用原網址加 ?city=chicago 或 ?city=chicago&mode=local。
本機可在完整專案根目錄執行 Start_Local_Server.bat；用 HTTP 開啟，不要直接雙擊 index.html。

資料：使用先前上傳的 buildings.zip（City of Chicago Building Footprints，2015 年檔案日期及最晚記載年份）。原 820,606 筆；保留 ACTIVE 且無拆除日期的 820,332 筆，排除 274 筆。已知年份 446,468，未知 373,864。建築年代依 YEAR_BUILT，不推估缺值。
來源：https://data.cityofchicago.org/d/syp8-uezg
原 EPSG:3435（美國測量英尺），轉地方公尺座標，0.1 m 量化；保留多部件與內環。5,921,029 個原始環座標（含閉合點）。全市概覽為由原向量即時建立的點陣快取；街區尺度顯示向量輪廓。無 API Key 或外部底圖。
地方年代分級沿用荷蘭參考圖（年代不明使用全球專案灰色 #555555）；全球分級使用既有 V5 固定圖例。

驗證：已通過 JS 語法檢查、gzip 完整性/SHA256 檢查、Node 模擬環境的實際資料解碼、空間索引、兩套年代分類、清除篩選及向量繪圖路徑測試。瀏覽器連線被執行環境政策阻擋，未完成真實瀏覽器視覺測試及 GitHub Pages 部署測試；舊城市資料未隨此次上傳，無法逐城實測，原路徑與資料設定保持不變。
