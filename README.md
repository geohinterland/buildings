# World Building Age Map V5.0 — 九城市 GitHub Pages 部署版

## 部署
1. 完整解壓 ZIP。將內部 index.html、core.html、app.js、palette.js、data/、.nojekyll 等檔案及資料夾一併放到 Repository 的 Pages 發布目錄，不要上傳 ZIP 本身。
2. 建議 GitHub Desktop：複製至本機 repository，Commit，再 Push origin。大量倫敦分塊不適合網頁逐次上傳。
3. Settings → Pages → Deploy from a branch → main / (root)（或原本發布目錄）。保留相對路徑；勿更改城市子目錄名。
4. 本機測試：執行 Start_Local_Server.bat（需要 Python 3），或在此目錄執行 `python -m http.server 8000`，再開啟 http://localhost:8000/。不要直接雙擊 index.html。

## 資料夾結構（沿用 V4）
- 根目錄：index.html、core.html、app.js、palette.js、.nojekyll、Start_Local_Server.bat。
- data/ 下直接放九個城市目錄：paris、taichung、berlin、beijing、rome、buenosaires、nyc、sydney、london。各城市內原有的子資料夾與專用程式保持不變。
- 本版已取消根目錄 cities/。若已部署先前 V5，可在備份後刪除舊 cities/ 以免重複佔用容量；既有 data/ 保留並合併更新。

## 資料與分級
- 巴黎、臺中、柏林沿用 V4 原有資料及渲染器，全部原始二進位分塊不變。
- 新增北京、羅馬、布宜諾斯艾利斯、紐約、雪梨、倫敦。統一頂端城市與分級選單；各城市保留自己的地圖渲染器、來源說明及原有研究工具，並非完全統一的底層 GIS 引擎。
- 雪梨、紐約、布宜諾斯艾利斯依原始記載或推估年份套用全球分級；地方模式為研究用建議分級。雪梨保留年代證據，布宜諾斯艾利斯保留跨年一致性篩選。
- 倫敦、羅馬、北京的全尺度一致性優先：使用原圖的年代分組作保守轉換；不能確定落在同一全球區間者呈棕灰色。括號保留原分組，故同一全球色可能有多列。地方模式保留來源分組。羅馬保留普查／原始年份兩種證據選擇，原始年份在檔案中只剩分類碼。北京原圖雖有遙測年份碼，概覽只有分組，故兩種尺度均以來源組轉換；1985 包含更早年代，2018 後未指定上限。
- 紐約上傳檔僅含 API 程式，不含建物資料，使用 Leaflet CDN、NYC ArcGIS 與 CARTO。網路或服務中斷時可能無法顯示。
- 布宜諾斯艾利斯向量 gzip 原樣移出 HTML，每區獨立請求；新概覽以輪廓起點單像素表示，並非全尺度實際面積。雪梨及羅馬 gzip 無損拆分。北京與倫敦沿用原本資料結構。
- 不代表九城資料的範圍、年代精度或建物定義可直接比較；資料來源及授權見城市原始介面。公開散布前須確認各來源授權，尤其臺中、雪梨、羅馬及北京。紐約與可選線上底圖需要網路；其他建物圖層為本機靜態檔案。
- 城市切換或分級切換會重載該地圖；視野與篩選重設。原有各城市特有操作不完全相同，PNG 匯出仍以原有三城市支援為準。
