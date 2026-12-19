# Agency Agents AI 角色庫｜中英雙語教學版

# Agency Agents AI Role Library | Bilingual Learning Edition

> 本 repo 源自開源專案 [`msitarzewski/agency-agents`](https://github.com/msitarzewski/agency-agents)，原作者 **Michael Sitarzewski**，採用 MIT License。本版本完整保留原作者的 283 個 AI Agent 角色設定檔，並加上繁體中文雙語索引、企業「產銷人發財」分類、產業組合模板與學員桌面安裝工具。
>
> This repository is a fork of the open-source project [`msitarzewski/agency-agents`](https://github.com/msitarzewski/agency-agents) by **Michael Sitarzewski** (MIT License). It keeps all 283 original AI agent role files and adds a Traditional Chinese / English bilingual index, enterprise "產銷人發財" function categories, industry team templates, and desktop installers for students.

---

## 兩邊隨時提取｜Two versions, always available

| 版本 | 分支 Branch | 內容 | 連結 |
|---|---|---|---|
| **100% 最原始版本** Original backup | `original-upstream` | 與上游原 repo 完全相同、不做任何修改的原始檔案（基準 commit `dca2ec4`） | [開啟 original-upstream](https://github.com/msn14911491-blip/agency-agents/tree/original-upstream) ・ [下載 ZIP](https://github.com/msn14911491-blip/agency-agents/archive/refs/heads/original-upstream.zip) |
| **中英雙語教學版** Bilingual edition | `main` | 保留原版 283 個英文角色檔與原始目錄結構，另新增雙語索引、企業分類、產業組合與桌面安裝工具 | [開啟 main](https://github.com/msn14911491-blip/agency-agents/tree/main) ・ [下載 ZIP](https://github.com/msn14911491-blip/agency-agents/archive/refs/heads/main.zip) |

原版英文說明文件請見 [`original-upstream` 分支的 README](https://github.com/msn14911491-blip/agency-agents/blob/original-upstream/README.md)。

---

## 學員 3 步驟安裝到桌面｜Install to Desktop in 3 steps

### Windows

1. 下載 [`desktop-installer/install-windows.bat`](https://github.com/msn14911491-blip/agency-agents/raw/main/desktop-installer/install-windows.bat) 和 [`desktop-installer/install-windows.ps1`](https://github.com/msn14911491-blip/agency-agents/raw/main/desktop-installer/install-windows.ps1)，兩個檔案放在同一個資料夾。
2. 雙擊 `install-windows.bat`（有 Git 會自動 clone，沒有 Git 會自動下載 ZIP 解壓縮）。
3. 桌面出現 `Agency-Agents-AI角色庫` 資料夾即完成。

### macOS

1. 下載 [`desktop-installer/install-mac.sh`](https://github.com/msn14911491-blip/agency-agents/raw/main/desktop-installer/install-mac.sh)。
2. 打開「終端機」，輸入 `bash `（後面留空格），把 `install-mac.sh` 拖進視窗後按 Enter。
3. 桌面出現 `Agency-Agents-AI角色庫` 資料夾即完成。

也可以直接在終端機執行：

```bash
git clone --depth 1 https://github.com/msn14911491-blip/agency-agents.git ~/Desktop/Agency-Agents-AI角色庫
```

安裝後請閱讀 [`desktop-installer/UNIVERSAL-AI-GUIDE.md`](desktop-installer/UNIVERSAL-AI-GUIDE.md)，了解如何在 ChatGPT、Claude、Gemini、Grok、Cursor 等 AI 工具中使用這些通用版角色檔。

---

## 內容導覽｜Contents

| 檔案 / 資料夾 | 說明 |
|---|---|
| [`zh-TW/CATALOG.md`](zh-TW/CATALOG.md) | 283 個角色的中英雙語總表（中文定位名稱、英文原名、原始領域、產銷人發財職能、適用企業類型、中文摘要、原版檔案連結） |
| [`zh-TW/catalog.json`](zh-TW/catalog.json) | 同一份總表的機器可讀 JSON 版本，方便搜尋、篩選或製作工具 |
| [`enterprise-catalog/README.md`](enterprise-catalog/README.md) | 企業類別 ×「產銷人發財」分類說明與擴充方式 |
| [`enterprise-catalog/01-產-生產與營運.md`](enterprise-catalog/01-產-生產與營運.md) | 產｜生產與營運（Production & Operations）角色清單 |
| [`enterprise-catalog/02-銷-行銷與業務銷售.md`](enterprise-catalog/02-銷-行銷與業務銷售.md) | 銷｜行銷與業務銷售（Marketing & Sales）角色清單 |
| [`enterprise-catalog/03-人-人力與組織協作.md`](enterprise-catalog/03-人-人力與組織協作.md) | 人｜人力與組織協作（People & Organization）角色清單 |
| [`enterprise-catalog/04-發-研發產品與設計.md`](enterprise-catalog/04-發-研發產品與設計.md) | 發｜研發產品與設計（R&D, Product & Design）角色清單 |
| [`enterprise-catalog/05-財-財務法務與管理.md`](enterprise-catalog/05-財-財務法務與管理.md) | 財｜財務法務與管理（Finance, Legal & Management）角色清單 |
| [`enterprise-catalog/industries/README.md`](enterprise-catalog/industries/README.md) | 產業組合總覽（5 組起手式範例＋原 repo 協作配方） |
| [`enterprise-catalog/industries/_template-industry-pack.md`](enterprise-catalog/industries/_template-industry-pack.md) | 新增產業／企業組合用的空白模板 |
| [`desktop-installer/`](desktop-installer/) | Windows / macOS 桌面一鍵安裝工具與 AI 通用版使用指南 |
| 原始角色資料夾 | `academic/`、`design/`、`engineering/`、`finance/`、`game-development/`、`gis/`、`healthcare/`、`marketing/`、`paid-media/`、`product/`、`project-management/`、`research/`、`sales/`、`security/`、`spatial-computing/`、`specialized/`、`support/`、`testing/`（原封不動保留） |
| 原始協作文件 | [`strategy/`](strategy/)、[`examples/`](examples/)、[`integrations/`](integrations/)（原封不動保留） |

---

## 「產銷人發財」五大職能｜Five enterprise functions

| 職能 | 名稱 | English | 主要職能角色數 | 含次要職能角色數 |
|---|---|---|---|---|
| **產** | [生產與營運](enterprise-catalog/01-產-生產與營運.md) | Production & Operations | 21 | 31 |
| **銷** | [行銷與業務銷售](enterprise-catalog/02-銷-行銷與業務銷售.md) | Marketing & Sales | 66 | 73 |
| **人** | [人力與組織協作](enterprise-catalog/03-人-人力與組織協作.md) | People & Organization | 16 | 22 |
| **發** | [研發產品與設計](enterprise-catalog/04-發-研發產品與設計.md) | R&D, Product & Design | 158 | 160 |
| **財** | [財務法務與管理](enterprise-catalog/05-財-財務法務與管理.md) | Finance, Legal & Management | 22 | 41 |
| | **合計 Total** | | **283** | |

每個角色有一個主要職能，跨部門角色另標次要職能。分類為教學整理觀點，可依企業需求調整。

## 原始領域統計｜Original divisions

| 原始領域 Division | 中文 | 角色數 |
|---|---|---|
| `academic` | 學術 | 6 |
| `design` | 設計 | 10 |
| `engineering` | 工程 | 66 |
| `finance` | 財務 | 5 |
| `game-development` | 遊戲開發 | 21 |
| `gis` | 地理資訊（GIS） | 13 |
| `healthcare` | 醫療健康 | 3 |
| `marketing` | 行銷 | 37 |
| `paid-media` | 付費媒體（廣告投放） | 7 |
| `product` | 產品 | 6 |
| `project-management` | 專案管理 | 7 |
| `research` | 研究 | 1 |
| `sales` | 業務銷售 | 9 |
| `security` | 資安 | 12 |
| `spatial-computing` | 空間運算 | 6 |
| `specialized` | 專項／跨領域 | 59 |
| `support` | 營運支援 | 6 |
| `testing` | 測試 | 9 |
| **合計 Total** | | **283** |

## 產業組合起手式｜Industry starter packs

- [房地產與包租代管 Real Estate & Rental Property Management](enterprise-catalog/industries/real-estate-rental-management.md)
- [個人品牌與自媒體影音 Personal Brand & Social Media Video](enterprise-catalog/industries/personal-brand-social-video.md)
- [電商與零售品牌 E-Commerce & Retail Brands](enterprise-catalog/industries/ecommerce-retail.md)
- [軟體與 AI 新創 Software & AI Startups](enterprise-catalog/industries/software-ai-startup.md)
- [傳統製造與 B2B 企業服務 Traditional Manufacturing & B2B Services](enterprise-catalog/industries/manufacturing-b2b.md)

之後會持續新增不同產業、企業規模與 AI 角色組合，歡迎使用[空白模板](enterprise-catalog/industries/_template-industry-pack.md)。

---

## 授權與致謝｜License & Credits

- 原始專案 Original project: [`msitarzewski/agency-agents`](https://github.com/msitarzewski/agency-agents) — Michael Sitarzewski 與貢獻者。
- 授權 License: MIT（見 [`LICENSE`](LICENSE)，原樣保留）。
- 中文名稱、摘要與「產銷人發財」分類為教學用途的翻譯與整理，若與原文有出入，以原版英文檔案為準。
