# 100note <sub><sup>百记</sup></sub>

[English](README.md)
[繁體中文](README_zh_TW.md)

**100note（百记）** 是一款 Mac 上的 Markdown 笔记软件，基于 Oleksandr Hlushchenko 的开源项目 [FSNotes](https://github.com/glushchenko/fsnotes)（MIT 许可）改进。笔记就是你自己文件夹里的普通 `.md` 文件，可以用任何编辑器打开，用什么方式同步都行。

![100note](100note-assets/screenshot-zh.png)

> ✨ 本项目由 AI 在开源项目 FSNotes 基础上改造，**[Prompt2App](https://prompt2app.dev)** 出品。想要自己的软件？[一句话生成一个 →](https://prompt2app.dev/create)
> <br/>
> Rebuilt by AI on top of the open-source FSNotes, by **[Prompt2App](https://prompt2app.dev)** — describe the app you want in one sentence and AI builds it.

## 1.0.2 新增

**手动拖动排序**：在文件夹的笔记列表里按住笔记上下拖，松手就落位。第一次拖动会自动把这个文件夹切到「手动排序」，以当时看到的顺序为起点；顺序存在文件夹里的 `.100note/order.json`（只记文件名先后，不改笔记内容，随文件夹同步）。置顶笔记仍在最上面，置顶区和普通区各自可拖；新笔记排在最上面；重命名、移动、删除笔记时顺序自动同步。只在具体文件夹里生效，「所有笔记」、标签和搜索结果里不能拖。

![手动拖动排序](100note-assets/sort-zh.png)

**排序方式和默认排序**：支持按修改日期、创建日期、标题和手动排序，修复了「视图 → 排序方式」切换后不生效、不保存的问题；「偏好设置 → 布局」底部可以直接选默认排序和升序/降序（默认按修改日期倒序，最新的排最前）。另外偏好设置里暂时隐藏了 Git 和「生成网页」两项功能。

![默认排序设置](100note-assets/prefs-sort-zh.png)

## 相对 FSNotes 优化了什么

| | FSNotes | 100note |
|---|---|---|
| **子文件夹里的笔记** | 选中一个文件夹后，子文件夹里的笔记混在列表里，分不清哪些是这个文件夹自己的。 | 搜索框旁加了一个切换按钮（⌥⌘S，「视图」菜单里也有）：可以只看这个文件夹自己的笔记，也可以连子文件夹一起看。一起看时，文件夹自己的笔记前面有文件夹小图标。 |
| **切换文件夹的速度** | 每次切换都要重建列表的每一行、反复排版，约 62～65 毫秒。 | 行视图复用、排版只做一次，约 37～44 毫秒，快了约 40%。 |
| **快速点文件夹没反应** | 快速连点两个不同的文件夹，第二下会被当成双击，选中不会变。 | 第二下点的是另一个文件夹，就直接切过去。 |
| **笔记排序** | 只能按修改日期、创建日期、标题排序，菜单切换有时不生效。 | 支持修改日期、创建日期、标题和手动拖动排序；「偏好设置 → 布局」可直接设默认排序和升/降序，每个文件夹可单独记排序。 |
| **列表里的摘要** | 摘要里会带出 Markdown 符号，比如表格的 `\|`、`\|---\|`、反引号、`**`、`----` 分隔线。 | 标题和摘要都只显示文字，不带这些符号。 |
| **账号密码** | 「账号：」「密码：」和正文一个样子，复制要自己选中。 | 自动识别账号、密码、用户名、邮箱、手机号、密钥、token 等写法：标签显示成灰色，值用等宽字体加浅底，旁边有复制按钮，点一下就复制。密码复制后 30 秒自动从剪贴板清掉。 |
| **分隔线和空行** | `-----` 显示成一长串减号；预览里多出来的空行会被吞掉。 | 编辑时 `-----` 画成一条细线；预览保留多出来的空行，和编辑时的间距一致。笔记文件本身不改。 |
| **粘贴表格** | 从终端、AI 回复里复制的框线表格（`┌─┬─┐ │ └─┴─┘`）粘贴进来还是一堆框线字符。 | 粘贴时自动转成 Markdown 表格，折行的单元格会合并回一格。想原样粘贴用 ⌥⇧⌘V。 |
| **预览模式** | 预览只能看，要改得先切回编辑模式再自己找位置。 | 像 Obsidian 一样在预览里直接改：单击表格格子就能打字（Tab、回车、方向键换格）；单击一段文字或列表项，原地显示它的 Markdown，字体不变。离开就自动保存，Esc 取消，⌘Z 撤销；⌥ 双击则切回编辑模式并跳到原文这一段。 |
| **双击标题栏** | 系统设置里「双击窗口标题栏」选「填充」时没有反应。 | 「填充」「缩放」都会放大窗口，「最小化」照旧。 |
| **界面样式** | 新版为 macOS 26 换成了大圆按钮、灰色侧栏、灰色选中。 | 保留 FSNotes 7.3 的紧凑样式：细长搜索框、白色侧栏、侧栏有焦点时选中行是蓝色。 |
| **不在程序坞显示** | 关掉程序坞图标又没开菜单栏图标时，就再也打不开窗口了。 | 关掉程序坞图标会自动打开菜单栏图标，反过来也一样。菜单栏图标换成 100note 的样式。 |
| **能和 FSNotes 同时装** | — | 有自己的名字、图标和 bundle ID（`com.prompt2app.100note`），设置也分开存，两个软件装在一起互不影响。 |
| **中文界面** | 新加的「隐藏 Markdown 语法」选项在中文界面显示英文。 | 补上了简体和繁体中文翻译。 |

其它功能和 FSNotes 一样。有两个很好用但不容易发现的：

- **代码块快捷键**：选中文字按 **⌃⌘C**（Control+Command+C）包成 ```` ``` ```` 代码块，没选中就插入一个空代码块；**⇧⌘C** 是行内代码。
- **编辑时直接看渲染效果**：「偏好设置 → 编辑器 → 隐藏 Markdown 语法」默认打开，编辑时标题、粗体、代码块直接显示成渲染后的样子，`#`、`**`、```` ``` ```` 这些符号会藏起来。

**从 FSNotes 换过来**：打开「偏好设置 → 常规」，点「默认存储」旁边的「更改」，选 FSNotes 用的那个笔记文件夹，原来的笔记和文件夹都在。

下载：[prompt2app.cn/apps/100note](https://prompt2app.cn/apps/100note/) · [GitHub Releases](https://github.com/prompt2app/100note/releases/latest)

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
