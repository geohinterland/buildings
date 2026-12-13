倫敦建築年代地圖 / London Building Age
使用方式：將 ZIP 完整解壓縮，雙擊 index.html。保留 data.js、overview.js 與 tiles 資料夾的相對位置。
不需網路、CDN 或 API key。若瀏覽器限制 file://，可以在資料夾開啟命令提示字元，執行 python -m http.server 8000，再開 http://localhost:8000/（需本機 Python）。
也可直接將資料夾上傳 GitHub Pages；請保留所有檔案。
操作：滑鼠滾輪縮放、拖曳平移、雙擊放大、觸控雙指縮放、左側圖例與快速定位。
資料：使用上傳的 LBSMv2_London.zip 及 greater-london-261209-free.gpkg.zip。
LBSM 2: https://data.london.gov.uk/dataset/london-building-stock-model-2-lbsm-2-2k55d
OSM / Geofabrik: https://www.openstreetmap.org/copyright ; https://download.geofabrik.de/europe/united-kingdom/england/greater-london/index.html
OSM 資料依 ODbL 授權。GLA 資料依原始來源的授權條款使用。保留出處。
方法：將 LBSM 英國國家格網座標 (EPSG:27700) 轉換至 EPSG:3857，與 OSM 多邊形進行點位於多邊形內的空間套疊。
位置同時位於多個建築輪廓時，採用面積最小的輪廓。相同座標、年代及標記的紀錄合計計數。優先採用已知年代標記=1，無已知紀錄才使用標記非1的年代；在該證據層級以最高票數決定區間，最高票數並列時標記為不明。未落入建築的紀錄不強制匹配至鄰近建築。已知標記並非獨立驗證。
保留原始8個年代區間，不把區間改為年份。OSM 多邊形圖徵不必然對應一棟獨立實體建築；可能有排屋合併、附屬建築或資料缺漏。這些差異會降低匹配率。
全區概覽：使用 EPSG:3857 的16公尺像素栅格（倫敦當地地面約10公尺），以 all_touched 呈現小型建築；同像素若重疊優先已知、再推估、再未知，不是年代面積統計，也不保證篩選時可找回被遮蓋的像素。
街區：每2公里 Web Mercator 方格一個向量資料區塊，座標量化至0.25 Web Mercator 公尺，顯示所有建築輪廓及孔洞。以可見範圍載入區塊。不是標準 XYZ/MVT 圖磚，而是本機離線向量分區。
本版通過 JavaScript 語法與向量資料結構、圖徵計數核對。環境瀏覽器禁止導航，未能完成視覺互動端到端測試。
統計見 statistics.json。
