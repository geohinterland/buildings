北京建築推估年代地圖 / Beijing Building Age

使用：將 ZIP 完整解壓縮，使用新版 Chrome、Edge 或 Firefox 開啟 index.html。
GitHub Pages：把 index.html、app.js、data/ 上傳至網站根目錄；在 Settings > Pages 選擇部署分支。無 API Key、無 CDN。所有資料在本地。
資料：CMAB, Zhang, Zhao & Long (2025), https://doi.org/10.1038/s41597-025-04730-5
原始資料為北京市 15 個 Shapefile，380,070 筆紀錄；379,842 筆有效輪廓已轉換，228 筆未繪製（包含量化後不足三個有效頂點等）。資料不是建築普查。年代依不透水面變遷推估，1985 表示1985及以前，AF2018 表示2018以後，非逐棟竣工年份。
低倍率使用 128、32、8 Web Mercator 公尺/像素圖磚，像素重疊時保留最後繪製的年代，因此不可用於精確面積統計。高倍率使用逐棟向量輪廓，頂點量化至 0.25 Web Mercator 公尺；圖例數量來自所有成功轉換的紀錄，不是目前畫面內的建築數。
各資料檔拆分但初始網頁仍載入所有資料；向量分區按視窗解壓縮。這不是標準 XYZ 或 MVT 圖磚。
