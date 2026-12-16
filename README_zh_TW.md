# 100note <sub><sup>百記</sup></sub>

[English](README.md) · [简体中文](README_zh_CN.md)

**100note（百記）** 是一款 Mac 上的 Markdown 筆記軟體，基於 Oleksandr Hlushchenko 的開源專案 [FSNotes](https://github.com/glushchenko/fsnotes)（MIT 授權）改進。

![100note](100note-assets/screenshot-zh.png)

## 相對 FSNotes 優化了什麼

- **子資料夾裡的筆記**：選中一個資料夾後，子資料夾裡的筆記會標出所在路徑（例如 `📁 伺服器 ·`），沒有標記的就是這個資料夾自己的筆記。
- **中文介面**：新加的「隱藏 Markdown 語法」選項補上了中文翻譯。
- **能和 FSNotes 同時安裝**：有自己的名稱、圖示和 bundle ID，設定分開儲存，互不影響。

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
