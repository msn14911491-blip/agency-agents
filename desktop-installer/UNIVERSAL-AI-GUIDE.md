# AI 通用版使用指南｜Universal AI Guide

> 這份指南教你如何把 `Agency-Agents-AI角色庫` 裡的角色設定檔（`.md`）用在各種 AI 工具中。  
> This guide explains how to use the agent role files (`.md`) in this library with any AI tool.

[← 回主頁 Back to README](../README.md)｜[中英雙語總表](../zh-TW/CATALOG.md)｜[產銷人發財分類](../enterprise-catalog/README.md)

---

## 一、什麼是「AI 通用版」？ / What is the universal version?

每個角色都是一份純文字的 Markdown（`.md`）檔案，內容包含角色定位、專業能力、工作流程、交付成果與溝通風格。因為是純文字，**不綁定任何一家 AI 工具**：只要能貼上文字或上傳檔案，就能讓 AI 依照這個角色的專業方式回答。

Each role is a plain-text Markdown file describing its identity, expertise, workflow, deliverables and communication style. Plain text works in any AI tool that accepts pasted text or file uploads.

---

## 二、安裝到桌面 / Install to Desktop

### Windows（3 步驟）
1. 打開 <https://github.com/msn14911491-blip/agency-agents>，點綠色 **Code** → **Download ZIP**，或直接下載 [`install-windows.bat`](https://github.com/msn14911491-blip/agency-agents/raw/main/desktop-installer/install-windows.bat) 與 [`install-windows.ps1`](https://github.com/msn14911491-blip/agency-agents/raw/main/desktop-installer/install-windows.ps1)（兩個檔案放在同一個資料夾）。
2. 雙擊 `install-windows.bat`。
3. 安裝完成後，桌面會出現 `Agency-Agents-AI角色庫` 資料夾並自動打開。

安裝程式會優先使用 Git 下載；若電腦沒有 Git，會自動改為下載 ZIP 並解壓縮。若桌面已有同名資料夾，安裝程式不會覆蓋，避免弄丟你自己的檔案。

也可以手動安裝：在 GitHub 頁面點 **Code → Download ZIP**，解壓縮後把資料夾改名為 `Agency-Agents-AI角色庫`，再拖到桌面。

### macOS（3 步驟）
1. 下載 [`install-mac.sh`](https://github.com/msn14911491-blip/agency-agents/raw/main/desktop-installer/install-mac.sh)。
2. 打開「終端機 Terminal」，輸入 `bash `（bash 後加一個空格），把下載的 `install-mac.sh` 拖進終端機視窗，按 Enter。
3. 安裝完成後，桌面會出現 `Agency-Agents-AI角色庫` 資料夾。

一行指令版本（已安裝 Git 時）：

```bash
git clone --depth 1 https://github.com/msn14911491-blip/agency-agents.git ~/Desktop/Agency-Agents-AI角色庫
```

---

## 三、在各種 AI 工具中使用 / Use in different AI tools

### 通用方法（適用所有 AI）
1. 在 [`zh-TW/CATALOG.md`](../zh-TW/CATALOG.md) 找到想用的角色，點「原版檔案」連結打開該 `.md`。
2. 用記事本、文字編輯或 VS Code 打開檔案，全選並複製內容。
3. 在 AI 對話框先貼上角色內容，再換行寫下你的任務。

範例提示：

```text
（貼上角色 .md 全文）

---
請依照以上角色設定，協助我完成以下任務：
我是房地產租賃業務，請幫我寫一篇 591 租屋物件的介紹文案，重點是近捷運、可租補。
```

### ChatGPT
- **貼上法**：直接把角色 `.md` 全文貼到對話框，再輸入任務。
- **上傳法**：點對話框的附件按鈕上傳 `.md` 檔，並輸入「請依照這個檔案中的角色設定來回答」。
- **重複使用**：如果帳號有「專案 Projects」或自訂 GPT 功能，可以把角色內容放在專案指示或 GPT 的 Instructions 中，之後不用每次重貼。

### Claude
- **貼上或上傳**：同通用方法。
- **Claude Projects**：把常用角色放進專案知識庫（Project knowledge），在該專案中的對話都能參考。
- **Claude Code**：原 repo 原生支援，可參考 [`integrations/claude-code/README.md`](../integrations/claude-code/README.md)。

### Gemini
- **貼上或上傳**：同通用方法。
- **Gems**：如果帳號有 Gems 功能，可以把角色內容貼到 Gem 的指示欄位，建立專屬角色。
- **Gemini CLI**：可參考 [`integrations/gemini-cli/`](../integrations/gemini-cli/)。

### Grok
- **貼上或上傳**：同通用方法。先貼角色內容，再描述任務即可。

### Cursor 與其他 AI 程式工具
- 可把角色 `.md` 放進專案中，在對話中用 `@檔名` 引用。
- 原 repo 也提供多種工具的整合檔與安裝腳本，請見 [`integrations/`](../integrations/) 與原始 [`README.md`（原版）](https://github.com/msn14911491-blip/agency-agents/blob/original-upstream/README.md)。

> 各 AI 工具的介面與功能名稱可能隨版本更新而改變，若找不到上述功能，使用「貼上法」一定可行。

---

## 四、依「產銷人發財」挑角色組隊 / Build a team by 產銷人發財

| 職能 | 適合處理的問題 | 分類頁 |
|---|---|---|
| **產** 生產與營運 | 流程、專案進度、客服、營運效率 | [01-產-生產與營運](../enterprise-catalog/01-產-生產與營運.md) |
| **銷** 行銷與業務銷售 | 開發客戶、成交、內容、社群、廣告、電商 | [02-銷-行銷與業務銷售](../enterprise-catalog/02-銷-行銷與業務銷售.md) |
| **人** 人力與組織協作 | 招募、訓練、團隊協作、組織變革 | [03-人-人力與組織協作](../enterprise-catalog/03-人-人力與組織協作.md) |
| **發** 研發產品與設計 | 產品、設計、程式開發、測試、資安、研究 | [04-發-研發產品與設計](../enterprise-catalog/04-發-研發產品與設計.md) |
| **財** 財務法務與管理 | 帳務、預算、合約、法遵、定價 | [05-財-財務法務與管理](../enterprise-catalog/05-財-財務法務與管理.md) |

### 組隊步驟
1. **寫下目標**：例如「這個月要增加租屋物件的詢問量」。
2. **判斷主要職能**：詢問量屬於「銷」。
3. **挑主角**：到「銷」分類頁挑 1 個最符合的角色，例如內容創作者或社群平台專家。
4. **補支援角色**：需要圖片就從「發」挑設計角色，需要確認文案合規就從「財」挑法遵角色。
5. **逐一對話或接力**：先請主角產出初稿，再把初稿交給支援角色檢查或優化。交接格式可參考 [`strategy/coordination/handoff-templates.md`](../strategy/coordination/handoff-templates.md)。
6. **參考產業組合**：[`enterprise-catalog/industries/`](../enterprise-catalog/industries/README.md) 已整理好 5 組產業起手式。

### 多角色接力範例提示

```text
你現在是「法遵檢查員」。以下是「內容創作者」產出的租屋貼文，
請檢查是否有誇大或不當的描述，並提出修改建議：

（貼上前一個角色的產出）
```

---

## 五、常見問題 / FAQ

- **檔案打開是亂碼？** 請用支援 UTF-8 的編輯器開啟（Windows 內建記事本、VS Code 都可以）。
- **角色都是英文？** 是的，原版角色設定是英文，但你可以用中文交代任務，並要求 AI「請用繁體中文回答」。中文名稱與摘要請看 [`zh-TW/CATALOG.md`](../zh-TW/CATALOG.md)。
- **想要最原始的版本？** 請到 [`original-upstream` 分支](https://github.com/msn14911491-blip/agency-agents/tree/original-upstream)。

---

## English summary

1. Install the library to your Desktop with `install-windows.bat` (Windows) or `bash install-mac.sh` (macOS). Without Git, the installers download and extract the GitHub ZIP automatically.
2. Pick a role from [`zh-TW/CATALOG.md`](../zh-TW/CATALOG.md) and open its original `.md` file.
3. Paste the full file (or upload it) into ChatGPT, Claude, Gemini, Grok, Cursor or any other AI tool, then describe your task.
4. Build a team with the 產 / 銷 / 人 / 發 / 財 function pages and the industry packs in [`enterprise-catalog/`](../enterprise-catalog/README.md).

Source: [`msitarzewski/agency-agents`](https://github.com/msitarzewski/agency-agents) by Michael Sitarzewski, MIT License.
