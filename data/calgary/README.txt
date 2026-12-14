Calgary 建築年代地圖 / Calgary Building Age Map
2026-12-14

【部署】
解壓縮，將 index.html、map.js、data 資料夾、README.txt 等放在同一目錄。
GitHub Pages：若已有 calgary 資料夾，將本套件內的內容上傳至該資料夾，不要再包一層 calgary。保留 data/chunks 和 data/overview 的相對路徑。
本機 Windows：若已安裝 Python，雙擊 start_map.bat，在瀏覽器打開 http://localhost:8765/ 。
也可以在資料夾內開啟終端機，執行 python -m http.server 8765，再開啟上述網址。
不要直接雙擊 index.html；瀏覽器的 file:// 安全限制可能阻止 JSON 讀取。
Leaflet 程式庫與 CARTO 深色底圖需要網路連線。無需 API Key。建築資料由本套件本機或 GitHub Pages 靜態檔案提供，不需再呼叫市府 API。

【來源】
City of Calgary – Buildings (uc4c-6kbd)
https://data.calgary.ca/Base-Maps/Buildings/uc4c-6kbd
City of Calgary – Current Year Property Assessments (Parcel) (4bsw-nn7w)
https://data.calgary.ca/Government/Current-Year-Property-Assessments-Parcel-/4bsw-nn7w
Open Calgary terms: https://data.calgary.ca/d/Open-Data-Terms/u45n-7awa
配色參考：https://bertspaan.nl/buildings/
來源為使用者提供 2026-12-14 匯出的兩份 Shapefile ZIP。
地籍欄位 year_of_co 為 YEAR_OF_CONSTRUCTION，property_t 為 PROPERTY_TYPE，roll_year 為評估年度。

【處理方法】
原始建築輪廓共 511,586 筆，全部輸出。地籍評估紀錄 605,774 筆（2026 年度）。
選取 LI（Land and Improvement）且有 1700–2026 年建造年份和非空幾何的紀錄，共 583,406 筆。
以完全相同的地籍幾何及年份去重後，共 389,103 筆幾何—年份組合。
兩份 WGS84 資料轉為 EPSG:3857，修復無效幾何。
以建築面內代表點與地籍空間配對：若涵蓋該點的有效年份一致，採用該年份；若不同，標為未知。
若代表點未配對到有效地籍年份，再檢查是否存在涵蓋建築至少 50% 面積且候選年份一致的地籍；符合則補配。
代表點成功配對 487,986 筆；面積補配 7 筆；年份衝突 2,022 筆；未找到符合規則的有效年份 21,571 筆。
共 487,993 筆取得地籍年份（95.388% 左右），23,593 筆未知。年份最小 1800，最大 2026。
1800 年共有 83 筆輪廓，是評估資料登錄結果，並非經確認的歷史建築；可能為預設值或其他異常，保留但需另行查證。

【顯示】
Zoom 8–13：市域 PNG 年代概覽圖（4096×4924），選擇年代時改以獨立年代圖層（2048×2462）組合。
Zoom 14–21：501 個空間分區內的向量建築輪廓由瀏覽器 Canvas 即時繪製；相對於 2500 公尺 Web Mercator 網格原點，以 0.1 投影公尺量化輪廓頂點；保留多邊形和內環。
圖例統計為整份來源資料的輪廓筆數，不是目前視窗內的數量。
不以市界額外裁切，來源輪廓含周邊地區；邊緣無地籍配對資料為灰色。
沒有右側 Building Detail 欄位。地圖本身不提供逐棟查詢。

【研究限制】
房地產評估的建造年份是帳戶／地籍層級的 Actual Year of Construction，並非每棟屋頂輪廓直接登錄的年份。車庫、附屬建物、多棟同地籍建築可能繼承同一個年份；相同地籍多年份衝突不擅自挑選。缺漏或不一致以灰色呈現。
地圖反映現存輪廓的估計年代，不能直接重建各年代全部建成區或已拆除建築。
低縮放比例的 PNG 對微小屋頂至少呈現約一個像素，密度及面積不可直接由概覽圖像素估算。

【驗證】
已檢查資料筆數、分區完整性、年代分級、PNG 輸出及 JavaScript 語法。此環境不能連線至外部 CDN，因此未能完成實際瀏覽器連線測試。
