# 100note <sub><sup>百记</sup></sub>

[简体中文](README_zh_CN.md) · [繁體中文](README_zh_TW.md)

**100note** is a Markdown note app for Mac, based on the open-source [FSNotes](https://github.com/glushchenko/fsnotes) by Oleksandr Hlushchenko (MIT License). Notes are plain `.md` files in your own folders, so you can open them with any editor and sync them however you like.

![100note](100note-assets/screenshot-en.png)

## What's improved over FSNotes

| | FSNotes | 100note |
|---|---|---|
| **Notes from subfolders** | When a folder is selected, notes from its subfolders show up mixed in with its own notes, and you can't tell which is which. | Notes from a subfolder are marked with the subfolder's path, e.g. `📁 Servers ·` or `📁 Projects/Specs ·`. Notes without a mark are in the selected folder itself. |
| **Runs side by side** | — | Own name, icon and bundle ID (`com.prompt2app.100note`), with separate settings, so it can be installed next to FSNotes without either one touching the other. |
| **Chinese UI** | The new *Hide Markdown syntax* option shows in English in the Chinese UI. | Translated to Simplified and Traditional Chinese. |

Everything else works like FSNotes. Two features worth knowing:

- **Code block shortcut**: select text and press **⌃⌘C** to wrap it in a ```` ``` ```` block (or insert an empty one). **⇧⌘C** makes inline code.
- **See formatting while you type**: with *Settings → Editor → Hide Markdown syntax* on (default), headings, bold and code blocks are shown formatted while you edit, without the `#`, `**` and ```` ``` ```` marks.

**Moving from FSNotes**: open *Settings → General*, click *Change* next to the default storage, and choose the folder FSNotes uses for its notes. All your notes and folders show up as they are.

Download: [prompt2app.dev](https://prompt2app.dev)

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
