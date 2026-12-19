# 企業類別 ×「產銷人發財」五大職能分類 / Enterprise Function Catalog

[← 回主頁 Back to README](../README.md)｜[中英雙語總表 Bilingual catalog](../zh-TW/CATALOG.md)

本資料夾把原 repo 的 283 個 AI Agent 角色，改用企業經營常用的 **「產、銷、人、發、財」** 五大職能重新整理，方便依企業部門與產業快速找到合適的角色。原版英文角色檔完全保留在原本的目錄中，這裡只做索引與分類。

This folder re-indexes all 283 original agent roles by the five core enterprise functions **產 (Production/Operations), 銷 (Marketing/Sales), 人 (People/HR), 發 (R&D/Product/Design), 財 (Finance/Legal/Management)**. Original English role files stay untouched in their original folders.

## 五大職能 / Five functions

| 職能 | 名稱 | English | 涵蓋的原始領域與角色類型 | 主要職能角色數 | 含次要職能 | 分類頁 |
|---|---|---|---|---|---|---|
| **產** | 生產與營運 | Production & Operations | Project Management、Support、營運、客服、供應鏈、工作流 | 21 | 31 | [`01-產-生產與營運.md`](01-產-生產與營運.md) |
| **銷** | 行銷與業務銷售 | Marketing & Sales | Sales、Marketing、Paid Media、售前顧問、商業策略 | 66 | 73 | [`02-銷-行銷與業務銷售.md`](02-銷-行銷與業務銷售.md) |
| **人** | 人力與組織協作 | People & Organization | HR、Coordination、Training、Academic | 16 | 22 | [`03-人-人力與組織協作.md`](03-人-人力與組織協作.md) |
| **發** | 研發產品與設計 | R&D, Product & Design | Engineering、Product、Design、Testing、Security、Research、Game、GIS、Spatial | 158 | 160 | [`04-發-研發產品與設計.md`](04-發-研發產品與設計.md) |
| **財** | 財務法務與管理 | Finance, Legal & Management | Finance、Legal、Compliance、Specialized Business | 22 | 41 | [`05-財-財務法務與管理.md`](05-財-財務法務與管理.md) |
| | **合計** | | | **283** | | |

## 分類邏輯 / How roles are classified

1. **主要職能（primary）**：每個角色恰好歸入一個主要職能，因此五類主要職能加總 = 283，方便統計與查找。
2. **次要職能（secondary）**：跨部門的角色可另外標註 1–2 個次要職能，例如「業務教練 Sales Coach」主要在「銷」，但同時支援業務人員訓練，所以次要職能是「人」。
3. **原始領域優先**：先依原 repo 的領域（division）決定預設職能，再針對 `specialized`、`support`、`healthcare` 等跨領域資料夾逐一判斷。
4. **適用企業類型**：每個角色另有產業標籤（例如「房地產與包租代管」、「個人品牌與自媒體影音」），可搭配 [`industries/`](industries/README.md) 的產業組合使用。
5. 分類屬於教學用途的整理觀點，若與你的企業組織不同，可直接調整 [`../zh-TW/catalog.json`](../zh-TW/catalog.json) 中的 `primary_function`、`functions`、`industries` 欄位。

## 如何逐步擴充 / How to extend

- **新增產業組合**：複製 [`industries/_template-industry-pack.md`](industries/_template-industry-pack.md)，改名為產業名稱（例如 `餐飲連鎖.md`），依「產銷人發財」填入角色，並在 [`industries/README.md`](industries/README.md) 的總覽表加一行連結。
- **新增企業規模或情境組合**（例如「一人公司」、「連鎖加盟」、「跨國企業」）：同樣使用模板，在模板的「組合類型」欄位註明即可。
- **新增自訂角色**：建議放在新的資料夾（例如 `custom-agents/`），不要修改原版角色檔，這樣 `original-upstream` 分支與原版檔案永遠保持乾淨。
- **調整職能歸類**：修改 `zh-TW/catalog.json`，並同步更新對應的五大職能分類頁與 `zh-TW/CATALOG.md`。
- **同步上游更新**：上游新增角色時，可從 `original-upstream` 分支比對差異，再把新角色補進總表與分類頁。

## 產業組合 / Industry packs

請見 [`industries/README.md`](industries/README.md)。
