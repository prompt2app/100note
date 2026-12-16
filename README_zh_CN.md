# 100note <sub><sup>百记</sup></sub>

[English](README.md)
[繁體中文](README_zh_TW.md)

**100note（百记）** 是一款 Mac 上的 Markdown 笔记软件，基于 Oleksandr Hlushchenko 的开源项目 [FSNotes](https://github.com/glushchenko/fsnotes)（MIT 许可）改进。笔记就是你自己文件夹里的普通 `.md` 文件，可以用任何编辑器打开，用什么方式同步都行。

![100note](100note-assets/screenshot-zh.png)

## 相对 FSNotes 优化了什么

| | FSNotes | 100note |
|---|---|---|
| **子文件夹里的笔记** | 选中一个文件夹后，它的子文件夹里的笔记会混在列表里，分不清哪些是这个文件夹自己的。 | 子文件夹里的笔记会标出所在路径，比如 `📁 服务器 ·`、`📁 项目资料/需求文档 ·`；没有标记的就是这个文件夹自己的笔记。 |
| **能和 FSNotes 同时装** | — | 有自己的名字、图标和 bundle ID（`com.prompt2app.100note`），设置也分开存，两个软件装在一起互不影响。 |
| **中文界面** | 新加的「隐藏 Markdown 语法」选项在中文界面显示英文。 | 补上了简体和繁体中文翻译。 |

其它功能和 FSNotes 一样。有两个很好用但不容易发现的：

- **代码块快捷键**：选中文字按 **⌃⌘C**（Control+Command+C）包成 ```` ``` ```` 代码块，没选中就插入一个空代码块；**⇧⌘C** 是行内代码。
- **编辑时直接看渲染效果**：「偏好设置 → 编辑器 → 隐藏 Markdown 语法」默认打开，编辑时标题、粗体、代码块直接显示成渲染后的样子，`#`、`**`、```` ``` ```` 这些符号会藏起来。

**从 FSNotes 换过来**：打开「偏好设置 → 常规」，点「默认存储」旁边的「更改」，选 FSNotes 用的那个笔记文件夹，原来的笔记和文件夹都在。

下载：[prompt2app.cn](https://prompt2app.cn)

---

以下是 FSNotes 原 README。

## FSNotes

[English](README.md)
[繁體中文](README_zh_TW.md)

FSNotes是适用于 macOS 和 iOS 的现代笔记管理器。

## macOS 应用

<a href="https://itunes.apple.com/app/fsnotes/id1277179284">
	<img src="https://fsnot.es/img/badge-download-on-the-mac-app-store.svg" alt="">
</a>

<img src="https://raw.githubusercontent.com/glushchenko/fsnotes/master/code.png" alt="macOS FSNotes" style="max-width:100%;">

### 主要功能

- **优先支持 Markdown**。也支持任何纯文本文件。
- **快速且轻量**。能够流畅处理 10k+ 个文件。
- **随时随地访问**。与 iCloud Drive 或 Dropbox 同步。
- **多文件夹**存储。
- **键盘为中心**。受 [nvalt](https://brettterpstra.com/projects/nvalt/) 启发的控件和快捷键。
- **代码块内语法高亮**。支持超过 170 种编程语言。
- **内联图片**支持。
- 使用**标签**进行组织。
- 使用 `[[双括号]]` 进行**跨笔记链接**。
- **弹性两窗格视图**。选择垂直或水平布局。
- 支持**外部编辑器**（更改会与 UI 实时同步）。
- **置顶**重要笔记。
- **快速复制笔记**到剪贴板。
- **暗黑模式**。
- AES-256 **加密**。
- **Mermaid 和 MathJax** 支持。
- 可选的**Git 版本控制**和**备份**。

---

## iOS 应用

<a href="https://itunes.apple.com/app/fsnotes-manager/id1346501102">
	<img src="https://fsnot.es/img/badge-download-on-the-app-store.svg" alt="">
</a>

<img width="300" alt="FSNotes for iOS" src="https://fsnot.es/img/fsnotes6-ios/s1x.webp?v=1.0"> <img width="300" alt="FSNotes for iOS" src="https://fsnot.es/img/fsnotes6-ios/s2x.webp?v=1.0">

### 主要功能

- 通过 iCloud Drive 进行**同步**。
- **3D Touch** 和**可配置键盘**。
- **TextBundle** 和 **EncryptedTextBundle** 容器。
- 保持与桌面应用同步的**置顶**笔记。
- **动态字体**。
- **暗黑模式**。
- **分享**扩展。
- **加密笔记**支持。
- **加密文件夹**支持。
- **Git** 集成。
- **网页**创建。

## 许可证

FSNotes 使用 **Swift 5** 编写，采用 MIT 许可证开源。

## 特别鸣谢

@zcohan（https://soulver.app）提供了 Soulver 核心框架 https://github.com/soulverteam/SoulverCore，用于简单的内联计算。
