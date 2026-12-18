# 100note <sub><sup>百记</sup></sub>

[简体中文](README_zh_CN.md) · [繁體中文](README_zh_TW.md)

**100note** is a Markdown note app for Mac, based on the open-source [FSNotes](https://github.com/glushchenko/fsnotes) by Oleksandr Hlushchenko (MIT License). Notes are plain `.md` files in your own folders, so you can open them with any editor and sync them however you like.

![100note](100note-assets/screenshot-en.png)

> ✨ Rebuilt by AI on top of the open-source FSNotes, by **[Prompt2App](https://prompt2app.dev)** — describe the app you want in one sentence and AI builds it. [Make one →](https://prompt2app.dev/create)

## What's new in 1.0.2

**Drag notes to reorder**: press and drag a note up or down in the notes list and drop it where you want. The first drag switches that folder to *Manual* sort, starting from the order you see; the order is kept in the folder's hidden `.100note/order.json` (file names only — note contents are untouched) and travels with the folder when synced. Pinned notes stay on top, the pinned and regular sections can each be reordered, new notes appear at the top, and renaming, moving or deleting a note keeps the order in sync. Works in a single folder; not in *All notes*, tags or search results.

![Drag notes to reorder](100note-assets/sort-en.png)

**Sorting options and default sort**: sort by modification date, creation date, title or manual order. *View → Sort By* now takes effect and is remembered; *Settings → Layout* has a *Default sort* row where you pick the sort and ascending/descending (the default is newest-modified first). Git and Web publishing are hidden in Settings for now.

![Default sort setting](100note-assets/prefs-sort-en.png)

## What's improved over FSNotes

| | FSNotes | 100note |
|---|---|---|
| **Notes from subfolders** | When a folder is selected, notes from its subfolders are mixed into the list and you can't tell which are the folder's own. | A toggle next to the search field (⌥⌘S, also in the *View* menu) shows either only the folder's own notes or its subfolders too. When subfolders are included, the folder's own notes get a small folder icon. |
| **Folder switching speed** | Every switch rebuilds each row of the list and lays it out several times: about 62–65 ms. | Row views are reused and laid out once: about 37–44 ms, roughly 40% faster. |
| **Quick clicks on folders** | Clicking two different folders quickly counts as a double-click, and the selection doesn't move. | If the second click is on another folder, it switches to it. |
| **Sorting** | Only modification date, creation date and title, and the menu choice sometimes does not stick. | Modification date, creation date, title and manual drag reorder; pick the default sort and direction in *Settings → Layout*, and each folder can remember its own sort. |
| **List previews** | Previews show Markdown marks such as table `\|` and `\|---\|`, backticks, `**` and `----` separators. | Titles and previews show plain text only. |
| **Accounts and passwords** | Lines like *Account:* or *Password:* look like any other text; you select the value to copy it. | Account, password, username, email, phone, key and token lines are recognised: the label is grey, the value is monospaced on a light background with a copy button next to it. Copied passwords are cleared from the clipboard after 30 seconds. |
| **Separators and blank lines** | `-----` shows as a row of dashes, and extra blank lines disappear in the preview. | `-----` is drawn as a thin rule in the editor, and the preview keeps extra blank lines. The file itself is unchanged. |
| **Pasting tables** | Box-drawing tables (`┌─┬─┐ │ └─┴─┘`) copied from a terminal or an AI chat paste as box characters. | They become Markdown tables when pasted, with wrapped cells joined back together. Use ⌥⇧⌘V to paste as is. |
| **Preview mode** | The preview is read-only; to change something you switch back and find the spot yourself. | Edit right in the preview, as in Obsidian: click a table cell and type (Tab, Return and the arrow keys move between cells); click a paragraph or list item to edit its Markdown in place, in the same font. Changes are saved as you leave them, Esc cancels and ⌘Z undoes. ⌥-double-click opens the source editor at that spot. |
| **Title bar double-click** | Does nothing when *Double-click a window's title bar* is set to *Fill* in System Settings. | *Fill* and *Zoom* both maximise the window; *Minimise* works as before. |
| **Look** | Newer versions switched to large round buttons, a grey sidebar and grey selection for macOS 26. | Keeps the compact FSNotes 7.3 look: slim search field, white sidebar, blue selection while the sidebar has focus. |
| **Hiding the Dock icon** | With both the Dock icon and the menu bar icon off, there is no way back to the window. | Turning off the Dock icon turns on the menu bar icon, and the other way round. The menu bar icon now shows 100note. |
| **Runs side by side** | — | Own name, icon and bundle ID (`com.prompt2app.100note`), with separate settings, so it can be installed next to FSNotes without either one touching the other. |
| **Chinese UI** | The new *Hide Markdown syntax* option shows in English in the Chinese UI. | Translated to Simplified and Traditional Chinese. |

Everything else works like FSNotes. Two features worth knowing:

- **Code block shortcut**: select text and press **⌃⌘C** to wrap it in a ```` ``` ```` block (or insert an empty one). **⇧⌘C** makes inline code.
- **See formatting while you type**: with *Settings → Editor → Hide Markdown syntax* on (default), headings, bold and code blocks are shown formatted while you edit, without the `#`, `**` and ```` ``` ```` marks.

**Moving from FSNotes**: open *Settings → General*, click *Change* next to the default storage, and choose the folder FSNotes uses for its notes. All your notes and folders show up as they are.

Download: [prompt2app.dev/apps/100note](https://prompt2app.dev/apps/100note/) · [GitHub Releases](https://github.com/prompt2app/100note/releases/latest)

---

The original FSNotes README follows.

## FSNotes

[简体中文](README_zh_CN.md) · [繁體中文](README_zh_TW.md)

**Own your notes. Find them instantly.**

FSNotes is a fast, native notes app for macOS and iOS. It gives you a focused writing experience while keeping every note in portable Markdown or plain-text files—not a proprietary database.

<img src="https://fsnot.es/img/fsnotes7/FSNotes7_macOS_Dark.webp?v=2" alt="FSNotes for macOS in Dark Mode" style="max-width:100%;">

## Why choose FSNotes

- **No lock-in.** Open and edit your notes with any compatible app, now or years from now.
- **Fast at any scale.** Search and navigate smoothly across collections of 10,000+ notes.
- **Built around your workflow.** Use multiple folders, external editors, iCloud Drive, Dropbox, and optional Git backups.
- **More than basic Markdown.** Connect ideas with tags and `[[links]]`, protect private notes with AES-256 encryption, and render code, Mermaid diagrams, and MathJax.

**Buy FSNotes and get regular updates through the App Store.**

<a href="https://itunes.apple.com/app/fsnotes/id1277179284">
	<img src="https://fsnot.es/img/badge-download-on-the-mac-app-store.svg" alt="Buy FSNotes on the Mac App Store">
</a>
<a href="https://itunes.apple.com/app/fsnotes-manager/id1346501102">
	<img src="https://fsnot.es/img/badge-download-on-the-app-store.svg" alt="Buy FSNotes on the App Store">
</a>

## FSNotes for iOS

<img width="300" alt="FSNotes for iOS" src="https://fsnot.es/img/fsnotes7/FSNotes7_iOS.webp?v=2"> <img width="300" alt="FSNotes for iOS in Dark Mode" src="https://fsnot.es/img/fsnotes7/FSNotes7_iOS_Dark.webp?v=2">

## Open source

FSNotes is written in **Swift 5** and released under the MIT license. App Store purchases support its continued development.
