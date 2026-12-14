慕尼黑建築年代地圖 / München Building Age Map
==============================================
使用：解壓縮整個 ZIP，開啟最上層 index.html，或 data/munich/index.html。
不需伺服器、API key、外部套件或網路連線。若整合現有 GitHub Pages，將 data/munich/ 整個資料夾複製進既有 data/，新增選單連結 data/munich/index.html；不要覆蓋既有根目錄 index.html。因未提供原本多城市選單程式，未修改現有選單。

資料來源及授權：
1. EUBUCCO v0.2，DE21.parquet（使用者上傳）。https://eubucco.com/data/download/v0.2
   依 region_id = DE212 選出慕尼黑市，共 325,070 筆；均為有效 Polygon。
   2,287 筆附 construction_year，來源欄均為 osm（OpenStreetMap），並非官方逐棟查驗年份。其餘 322,783 筆無年份。
   來源幾何及屬性可能包含巴伐利亞政府、OSM 等；上游授權與歸屬詳見 https://docs.eubucco.com/v0.2/ ，OSM 來源須歸屬 OpenStreetMap contributors（ODbL）。公開轉載前應核對原始資料集的授權及再散布條件。
2. Statistische Ämter des Bundes und der Länder, Zensus 2022, Gebäude nach Baujahr (Jahrzehnte) in Gitterzellen, Version 1: 03.04.2025，100m-Gitter CSV（使用者上傳）。資料時點 2022-05-15。
   Datenlizenz Deutschland – Namensnennung – Version 2.0: https://www.govdata.de/dl-de/by-2-0
   官方入口：https://www.destatis.de/DE/Themen/Gesellschaft-Umwelt/Bevoelkerung/Zensus2022/_inhalt.html
   統計對象為有住宅空間的建築，並按地址座標指派；CKM 隱私處理改變部分計數，合計可能不等於分項和。破折號代表精確零或經處理後為零，並非已知缺失的個別建築。部分網格不在資料中。
3. 逐棟原始年份 11 級顏色參考 Bert Spaan，https://bertspaan.nl/buildings/ 。網格年代採 10 級近似同色系，因統計區間不同而單獨列示，不能當成原本荷蘭圖的分級。

方法：
原始幾何坐標為 EPSG:3035，使用 representative point（point_on_surface）所在 100m 網格作空間連結。格網僅保留包含慕尼黑建築代表點且有普查資料的 13,956 格，其中 9,888 格具有唯一最高的公布年代類別，4,068 格沒有唯一最高類別（並列或全為零）。邊界格網可能跨市界；原始普查格網計數不按市界切割。
原始年份優先。對原始無年份且 EUBUCCO type=residential 的輪廓，若格網有唯一最高公布類別，則顯示該格網類別的參考色，共 116,078 筆。其餘 206,705 筆顯示灰色。最高公布類別不一定占多數；同一格的住宅未必同年建造。沒有對非住宅推定年代，也沒有生成假年份。住宅 type 可能來自模型分類。2022 年普查不能代表後續新建或拆除建築。網格模式以原始 100m 格顯示，非市域邊界裁切的普查全量資料。

技術：
採原生 Canvas 2D，幾何以 0.25m 精度量化，按 1km 空間桶分組，縮放時在可視範圍繪製原始建築多邊形（非固定 XYZ raster/vector tiles）。此版不含道路、水系或地名底圖，不依賴外部 API。圖層可放大到單棟，灰色與年代類別可開關。初次載入大型 JS 資料會消耗記憶體，建議桌面 Chrome/Edge/Firefox。未加入右側詳細資料欄。
研究限制：現存建築年代不等於歷史都市建成區；格網參考不應作逐棟時間序列統計。

GitHub 網頁上傳版：原始 buildings.js 拆為 buildings-01.js 與 buildings-02.js，資料及功能不變。請上傳兩個 JS、index.html 和 README.txt 至既有 data/munich/，覆蓋該資料夾內的 index.html，不要覆蓋網站根目錄的 index.html。舊 buildings.js 不再使用，可刪除。
