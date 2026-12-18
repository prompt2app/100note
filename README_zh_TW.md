# 100note <sub><sup>百記</sup></sub>

[English](README.md) · [简体中文](README_zh_CN.md)

**100note（百記）** 是一款 Mac 上的 Markdown 筆記軟體，基於 Oleksandr Hlushchenko 的開源專案 [FSNotes](https://github.com/glushchenko/fsnotes)（MIT 授權）改進。

![100note](100note-assets/screenshot-zh.png)

> ✨ 本專案由 AI 在開源專案 FSNotes 基礎上改造，**[Prompt2App](https://prompt2app.dev)** 出品。想要自己的軟體？[一句話生成一個 →](https://prompt2app.dev/create)
> <br/>
> Rebuilt by AI on top of the open-source FSNotes, by **[Prompt2App](https://prompt2app.dev)** — describe the app you want in one sentence and AI builds it.

## 1.0.2 新增

**手動拖曳排序**：在資料夾的筆記列表裡按住筆記上下拖，放開就定位。第一次拖曳會自動把這個資料夾切到「手動排序」，以當時看到的順序為起點；順序存在資料夾裡的 `.100note/order.json`（只記檔名先後，不改筆記內容，隨資料夾同步）。置頂筆記仍在最上面，置頂區和普通區各自可拖；新筆記排在最上面；重新命名、移動、刪除筆記時順序自動同步。只在單一資料夾裡有效，「所有筆記」、標籤和搜尋結果裡不能拖。

![手動拖曳排序](100note-assets/sort-zh.png)

**排序方式和預設排序**：支援修改日期、建立日期、標題和手動排序，修正了「檢視 → 排序方式」切換後不生效、不儲存的問題；「偏好設定 → 版面」底部可以直接選預設排序和升冪/降冪（預設依修改日期由新到舊）。另外偏好設定裡暫時隱藏了 Git 和「產生網頁」兩項功能。

![預設排序設定](100note-assets/prefs-sort-zh.png)

## 相對 FSNotes 優化了什麼

- **子資料夾裡的筆記**：搜尋框旁加了切換按鈕（⌥⌘S，「檢視」選單裡也有），可以只看這個資料夾自己的筆記，也可以連子資料夾一起看。一起看時，資料夾自己的筆記前面有資料夾小圖示。
- **切換資料夾更快**：列表的列重複使用、排版只做一次，從約 62～65 毫秒降到約 37～44 毫秒，快了約 40%。
- **快速點資料夾不再沒反應**：快速連點兩個不同的資料夾，第二下會直接切過去，不會被當成雙擊。
- **筆記排序**：支援修改日期、建立日期、標題和手動拖曳排序；「偏好設定 → 版面」可直接設預設排序和升/降冪，每個資料夾可單獨記排序。
- **列表摘要不帶 Markdown 符號**：表格的 `|`、`|---|`、反引號、`**`、`----` 分隔線都不顯示，只顯示文字。
- **帳號密碼**：自動識別帳號、密碼、使用者名稱、信箱、手機號、金鑰、token 等寫法，標籤顯示成灰色，值用等寬字型加淺底，旁邊有複製按鈕。密碼複製後 30 秒自動從剪貼簿清掉。
- **分隔線和空行**：編輯時 `-----` 畫成一條細線；預覽保留多出來的空行，和編輯時的間距一致，筆記檔案本身不改。
- **貼上表格**：從終端機、AI 回覆複製的框線表格（`┌─┬─┐ │ └─┴─┘`）貼上時自動轉成 Markdown 表格。想原樣貼上用 ⌥⇧⌘V。
- **預覽裡直接編輯**：像 Obsidian 一樣在預覽裡直接改：單擊表格儲存格就能打字（Tab、Return、方向鍵換格）；單擊一段文字或清單項目，原地顯示它的 Markdown，字型不變。離開就自動儲存，Esc 取消，⌘Z 復原；⌥ 雙擊則切回編輯模式並跳到原文這一段。
- **雙擊標題列**：系統設定選「填滿」時也會放大視窗。
- **介面樣式**：保留 FSNotes 7.3 的緊湊樣式（細長搜尋框、白色側邊欄、藍色選取），不用新版為 macOS 26 換上的大圓按鈕和灰色側邊欄。
- **不在 Dock 顯示**：關掉 Dock 圖示會自動打開選單列圖示，避免再也打不開視窗；選單列圖示換成 100note 的樣式。
- **能和 FSNotes 同時安裝**：有自己的名稱、圖示和 bundle ID，設定分開儲存，互不影響。
- **中文介面**：新加的「隱藏 Markdown 語法」選項補上了中文翻譯。

---

以下是 FSNotes 原 README。

## FSNotes

[English](README.md)
[简体中文](README_zh_CN.md)

FSNotes是一款適用於 macOS 和 iOS 的現代筆記管理器。

## macOS 應用程式

<a href="https://itunes.apple.com/app/fsnotes/id1277179284">
	<img src="https://fsnot.es/img/badge-download-on-the-mac-app-store.svg" alt="">
</a>

<img src="https://raw.githubusercontent.com/glushchenko/fsnotes/master/code.png" alt="macOS FSNotes" style="max-width:100%;">

### 主要功能

- **Markdown 优先**。也支持任何纯文本文件。
- **快速且輕量**。能夠流暢處理 10k+ 個文件。
- **隨時隨地訪問**。與 iCloud Drive 或 Dropbox 同步。
- **多資料夾**存儲。
- **鍵盤為中心**。受 [nvalt](https://brettterpstra.com/projects/nvalt/) 啟發的控件和快捷鍵。
- **程式碼塊內語法高亮**。支持超過 170 種編程語言。
- **內嵌圖片**支持。
- 使用**標籤**進行組織。
- 使用 `[[雙括號]]` 進行**跨筆記鏈接**。
- **彈性兩窗格視圖**。選擇垂直或水平佈局。
- 支持**外部編輯器**（更改會與 UI 實時同步）。
- **置頂**重要筆記。
- **快速複製筆記**到剪貼板。
- **暗黑模式**。
- AES-256 **加密**。
- **Mermaid 和 MathJax** 支持。
- 可選的**Git 版本控制**和**備份**。

---

## iOS 應用程式

<a href="https://itunes.apple.com/app/fsnotes-manager/id1346501102">
	<img src="https://fsnot.es/img/badge-download-on-the-app-store.svg" alt="">
</a>

<img width="300" alt="FSNotes for iOS" src="https://fsnot.es/img/fsnotes6-ios/s1x.webp?v=1.0"> <img width="300" alt="FSNotes for iOS" src="https://fsnot.es/img/fsnotes6-ios/s2x.webp?v=1.0">

### 主要功能

- 通過 iCloud Drive 進行**同步**。
- **3D Touch** 和**可配置鍵盤**。
- **TextBundle** 和 **EncryptedTextBundle** 容器。
- 保持與桌面應用同步的**置頂**筆記。
- **動態字體**。
- **暗黑模式**。
- **分享**擴展。
- **加密筆記**支持。
- **加密資料夾**支持。
- **Git** 集成。
- **網頁**創建。

## 許可證

FSNotes 使用 **Swift 5** 編寫，採用 MIT 許可證開源。

## 特別鳴謝

@zcohan（https://soulver.app）提供了 Soulver 核心框架 https://github.com/soulverteam/SoulverCore，用於簡單的內嵌計算。
