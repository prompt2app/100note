//
//  MPreviewContainerView.swift
//  FSNotes
//
//  Created by Oleksandr Hlushchenko on 21.12.2025.
//  Copyright © 2025 Oleksandr Hlushchenko. All rights reserved.
//

import AppKit
import WebKit

class MPreviewContainerView: NSView {
    
    // UI Elements
    public var webView: MPreviewView!
    private var findPanel: MPreviewFindPanel!
    private var findPanelHeightConstraint: NSLayoutConstraint!
    
    // Search state
    private var currentMatchIndex = 0
    private var totalMatches = 0
    public var isFindPanelVisible = false
    
    // MARK: - Initialization
    init(frame: NSRect, note: Note, closure: MPreviewViewClosure?, force: Bool = false) {
        super.init(frame: frame)
        setupWebView(note: note, closure: closure, force: force)
        setupFindPanel()
        setupLayout()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
    
    private func setupLayout() {
        NSLayoutConstraint.activate([
            webView.leadingAnchor.constraint(equalTo: leadingAnchor),
            webView.trailingAnchor.constraint(equalTo: trailingAnchor),
            webView.topAnchor.constraint(equalTo: findPanel.bottomAnchor),
            webView.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
    }
    
    private func setupWebView(note: Note, closure: MPreviewViewClosure?, force: Bool) {
        webView = MPreviewView(frame: bounds, note: note, closure: closure, force: force)
        webView.translatesAutoresizingMaskIntoConstraints = false
        addSubview(webView)
    }
    
    private func setupFindPanel() {
        findPanel = MPreviewFindPanel()
        findPanel.translatesAutoresizingMaskIntoConstraints = false
        addSubview(findPanel)
        
        NSLayoutConstraint.activate([
            findPanel.leadingAnchor.constraint(equalTo: leadingAnchor),
            findPanel.trailingAnchor.constraint(equalTo: trailingAnchor),
            findPanel.topAnchor.constraint(equalTo: topAnchor)
        ])
        
        findPanel.isHidden = true
        findPanel.panelHeightConstraint.constant = 0
    
        // Callbacks
        findPanel.onSearch = { [weak self] searchText in
            self?.performSearch(searchText)
        }
        
        findPanel.onNext = { [weak self] in
            self?.findNext()
        }
        
        findPanel.onPrevious = { [weak self] in
            self?.findPrevious()
        }
        
        findPanel.onDone = { [weak self] in
            self?.hideFindPanel()
        }
    }
    
    // MARK: - Public API
    
    var previewView: MPreviewView {
        return webView
    }
    
    func showFindPanel() {
        window?.makeFirstResponder(self)
        
        isFindPanelVisible = true
        
        let pasteboard = NSPasteboard(name: .find)
        if let searchText = pasteboard.string(forType: .string) {
            pasteboard.clearContents()
            findPanel.searchField.stringValue = searchText
            findPanel.onSearch?(searchText)
        }
        
        findPanel.show()
    }

    func hideFindPanel() {
        isFindPanelVisible = false
        
        findPanel.hide()
        clearHighlights()
    }
    
    func toggleFindPanel() {
        if isFindPanelVisible {
            hideFindPanel()
        } else {
            showFindPanel()
        }
    }
    
    // MARK: - Search Implementation
    
    private func performSearch(_ searchText: String) {
        guard !searchText.isEmpty else {
            clearHighlights()
            return
        }
        
        let escapedText = searchText
            .replacingOccurrences(of: "\\", with: "\\\\")
            .replacingOccurrences(of: "'", with: "\\'")
            .replacingOccurrences(of: "\"", with: "\\\"")
        
        let jsCode = """
        (function() {
            document.querySelectorAll('.mpreview-find-highlight').forEach(el => {
                var parent = el.parentNode;
                parent.replaceChild(document.createTextNode(el.textContent), el);
                parent.normalize();
            });
            
            var searchText = '\(escapedText)';
            if (searchText.length === 0) return 0;
            
            var escapedSearch = searchText.replace(/[.*+?^${}()|[\\]\\\\]/g, '\\\\$&');
            var regex = new RegExp('(' + escapedSearch + ')', 'gi');
            
            var walker = document.createTreeWalker(
                document.body,
                NodeFilter.SHOW_TEXT,
                {
                    acceptNode: function(node) {
                        if (node.parentNode.nodeName === 'SCRIPT' || 
                            node.parentNode.nodeName === 'STYLE' ||
                            node.parentNode.classList.contains('mpreview-find-highlight')) {
                            return NodeFilter.FILTER_REJECT;
                        }
                        return NodeFilter.FILTER_ACCEPT;
                    }
                },
                false
            );
            
            var nodesToReplace = [];
            while(walker.nextNode()) {
                var node = walker.currentNode;
                if(regex.test(node.textContent)) {
                    nodesToReplace.push(node);
                }
            }
            
            var matchCount = 0;
            nodesToReplace.forEach(function(node) {
                var text = node.textContent;
                var matches = text.match(regex);
                if (!matches) return;
                
                var fragment = document.createDocumentFragment();
                var lastIndex = 0;
                
                var tempText = text;
                while(true) {
                    var match = regex.exec(tempText);
                    if (!match) break;
                    
                    var index = match.index;
                    
                    if (index > lastIndex) {
                        fragment.appendChild(document.createTextNode(tempText.substring(lastIndex, index)));
                    }
                    
                    var mark = document.createElement('mark');
                    mark.className = 'mpreview-find-highlight';
                    mark.setAttribute('data-index', matchCount);
                    mark.textContent = match[0];
                    fragment.appendChild(mark);
                    
                    matchCount++;
                    lastIndex = index + match[0].length;
                }
                
                if (lastIndex < text.length) {
                    fragment.appendChild(document.createTextNode(tempText.substring(lastIndex)));
                }
                
                node.parentNode.replaceChild(fragment, node);
            });
            
            var firstMatch = document.querySelector('.mpreview-find-highlight');
            if(firstMatch) {
                firstMatch.classList.add('current-match');
                firstMatch.scrollIntoView({behavior: 'smooth', block: 'center'});
            }
            
            return matchCount;
        })();
        """
        
        webView.evaluateJavaScript(jsCode) { [weak self] result, error in
            if error != nil {
                print("Search error: \\(error)")
            }
            
            if let count = result as? Int {
                self?.totalMatches = count
                self?.currentMatchIndex = count > 0 ? 1 : 0
                self?.findPanel.updateStatus(current: self?.currentMatchIndex ?? 0,
                                            total: self?.totalMatches ?? 0)
            }
        }
        
        injectHighlightStyles()
    }
    
    func getSelectedText(completion: @escaping (String?) -> Void) {
        let javascript = "window.getSelection().toString()"
        
        webView.evaluateJavaScript(javascript) { (result, error) in
            if let error = error {
                print("Error: \(error)")
                completion(nil)
            } else {
                completion(result as? String)
            }
        }
    }
    
    private func injectHighlightStyles() {
        let css = """
        mark.mpreview-find-highlight {
            background-color: rgba(255, 255, 0, 0.35);
            color: inherit;
            padding: 1px 0;
            border-radius: 2px;
        }
        mark.mpreview-find-highlight.current-match {
            background-color: rgba(255, 143, 0, 0.8) !important;
            outline: 2px solid rgba(255, 100, 0, 0.6);
        }
        """
        
        let escapedCSS = css
            .replacingOccurrences(of: "\n", with: " ")
            .replacingOccurrences(of: "'", with: "\\'")
        
        let jsCode = """
        (function() {
            var style = document.getElementById('mpreview-find-style');
            if(!style) {
                style = document.createElement('style');
                style.id = 'mpreview-find-style';
                document.head.appendChild(style);
            }
            style.innerHTML = '\(escapedCSS)';
        })();
        """
        
        webView.evaluateJavaScript(jsCode)
    }
    
    public func findNext() {
        guard totalMatches > 0 else { return }
        
        let jsCode = """
        (function() {
            var marks = document.querySelectorAll('.mpreview-find-highlight');
            if(marks.length === 0) return 0;
            
            var current = document.querySelector('.current-match');
            if(current) {
                current.classList.remove('current-match');
            }
            
            var currentIndex = current ? Array.from(marks).indexOf(current) : -1;
            var nextIndex = (currentIndex + 1) % marks.length;
            
            marks[nextIndex].classList.add('current-match');
            marks[nextIndex].scrollIntoView({behavior: 'smooth', block: 'center'});
            
            return nextIndex + 1;
        })();
        """
        
        webView.evaluateJavaScript(jsCode) { [weak self] result, error in
            if let index = result as? Int {
                self?.currentMatchIndex = index
                self?.findPanel.updateStatus(current: index, total: self?.totalMatches ?? 0)
            }
        }
    }
    
    private func findPrevious() {
        guard totalMatches > 0 else { return }
        
        let jsCode = """
        (function() {
            var marks = document.querySelectorAll('.mpreview-find-highlight');
            if(marks.length === 0) return 0;
            
            var current = document.querySelector('.current-match');
            if(current) {
                current.classList.remove('current-match');
            }
            
            var currentIndex = current ? Array.from(marks).indexOf(current) : 0;
            var prevIndex = currentIndex - 1;
            if(prevIndex < 0) prevIndex = marks.length - 1;
            
            marks[prevIndex].classList.add('current-match');
            marks[prevIndex].scrollIntoView({behavior: 'smooth', block: 'center'});
            
            return prevIndex + 1;
        })();
        """
        
        webView.evaluateJavaScript(jsCode) { [weak self] result, error in
            if let index = result as? Int {
                self?.currentMatchIndex = index
                self?.findPanel.updateStatus(current: index, total: self?.totalMatches ?? 0)
            }
        }
    }
    
    private func clearHighlights() {
        let jsCode = """
        (function() {
            document.querySelectorAll('.mpreview-find-highlight').forEach(el => {
                var parent = el.parentNode;
                parent.replaceChild(document.createTextNode(el.textContent), el);
                parent.normalize();
            });
        })();
        """
        webView.evaluateJavaScript(jsCode)
        totalMatches = 0
        currentMatchIndex = 0
        findPanel.updateStatus(current: 0, total: 0)
    }
    
    @objc override func performTextFinderAction(_ sender: Any?) {
        guard let menuItem = sender as? NSMenuItem else {
            return
        }
        
        switch NSTextFinder.Action(rawValue: menuItem.tag) {
        case .showFindInterface:
            showFindPanel()
            
        case .hideFindInterface:
            hideFindPanel()
            
        case .nextMatch:
            findNext()
            
        case .previousMatch:
            findPrevious()
            
        case .showReplaceInterface:
            break
            
        case .replace, .replaceAll, .replaceAndFind:
            break
            
        case .setSearchString:
            getSelectedText { [weak self] text in
                if let text = text, !text.isEmpty {
                    self?.performSearch(text)
                }
            }
            
        case .selectAll, .selectAllInSelection:
            break
            
        default:
            break
        }
    }
    
    func getScrollState(_ completion: @escaping (CGPoint?, Int?) -> Void) {
        let js = "({ x: window.scrollX, y: window.scrollY, line: previewSourceLineAfterScrolling() })"

        webView.evaluateJavaScript(js) { result, _ in
            if let dict = result as? [String: Any],
               let x = dict["x"] as? NSNumber,
               let y = dict["y"] as? NSNumber {
                completion(CGPoint(x: x.doubleValue, y: y.doubleValue), (dict["line"] as? NSNumber)?.intValue)
            } else {
                completion(nil, nil)
            }
        }
    }
    
    func restoreScrollPosition(_ point: CGPoint) {
        let js = "restorePreviewScrollPosition(\(point.x), \(point.y));"
        webView.evaluateJavaScript(js, completionHandler: nil)
    }

    func restoreSourceLine(_ line: Int) {
        webView.evaluateJavaScript("scrollToSourceLine(\(line));", completionHandler: nil)
    }
}

// MARK: - 100note: double-click in the preview to edit that spot

class PreviewEditHereHandler: NSObject, WKScriptMessageHandler {
    func userContentController(_ userContentController: WKUserContentController, didReceive message: WKScriptMessage) {
        guard let body = message.body as? [String: Any],
              let line = (body["line"] as? NSNumber)?.intValue,
              let webView = message.webView else { return }
        let endLine = (body["endLine"] as? NSNumber)?.intValue ?? line
        let word = (body["word"] as? String ?? "").trimmingCharacters(in: .whitespacesAndNewlines)

        let controllers = NSApp.windows.compactMap { $0.contentViewController as? EditorViewController }
        guard let vc = controllers.first(where: { $0.vcEditor?.markdownView?.webView === webView }),
              let editor = vc.vcEditor, editor.isPreviewEnabled() else { return }

        vc.togglePreview(self)

        // Wait for the editor to be filled and its own scroll restore to finish
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.25) {
            guard let note = editor.note, !editor.isPreviewEnabled() else { return }
            let source = editor.string as NSString
            let rendered = note.cleanMetaData(content: note.content.string)
            let offset = note.content.string.components(separatedBy: "\n").count - rendered.components(separatedBy: "\n").count

            // Character range of source lines [line, endLine] (1-based, after front matter)
            func start(ofLine n: Int) -> Int {
                var location = 0, current = 1
                while current < n, location < source.length {
                    let r = source.lineRange(for: NSRange(location: location, length: 0))
                    location = NSMaxRange(r); current += 1
                }
                return min(location, source.length)
            }
            let blockStart = start(ofLine: line + offset)
            let blockEnd = NSMaxRange(source.lineRange(for: NSRange(location: min(start(ofLine: endLine + offset), source.length), length: 0)))
            let block = NSRange(location: blockStart, length: max(0, blockEnd - blockStart))

            var target = NSRange(location: blockStart, length: 0)
            if !word.isEmpty, word.count <= 200 {
                let found = source.range(of: word, options: [], range: block)
                if found.location != NSNotFound { target = found }
            }

            editor.window?.makeFirstResponder(editor)
            editor.setSelectedRange(target)
            editor.scrollRangeToVisible(target)
            editor.showFindIndicator(for: target.length > 0 ? target : NSRange(location: target.location, length: min(1, source.length - target.location)))
        }
    }
}


// MARK: - 100note: edit a block of the preview in place

class PreviewBlockEditHandler: NSObject, WKScriptMessageHandler {
    private struct Edit {
        weak var note: Note?
        let id: String
        let lineRange: Range<Int>   // 0-based line indexes in the note's source
        let previewEndLine: Int     // last line of the block, as numbered in the preview
        let original: String
    }

    private var edit: Edit?

    func userContentController(_ userContentController: WKUserContentController, didReceive message: WKScriptMessage) {
        guard let body = message.body as? [String: Any],
              let id = body["id"] as? String,
              let webView = message.webView as? MPreviewView else { return }

        switch body["type"] as? String {
        case "cellBegin":
            beginCell(id: id, line: (body["line"] as? NSNumber)?.intValue ?? 0, column: (body["column"] as? NSNumber)?.intValue ?? 0, webView: webView)
            return
        case "cellFinish":
            finishCell(id: id, save: body["save"] as? Bool == true, text: body["text"] as? String ?? "", webView: webView)
            return
        default:
            break
        }

        if body["finish"] as? Bool == true {
            finish(id: id, save: body["save"] as? Bool == true, text: body["text"] as? String ?? "", next: body["next"] as? [String: Any], webView: webView)
        } else if let line = (body["line"] as? NSNumber)?.intValue {
            let endLine = (body["endLine"] as? NSNumber)?.intValue ?? line
            begin(id: id, line: line, endLine: endLine, word: body["word"] as? String ?? "", webView: webView)
        }
    }

    private func begin(id: String, line: Int, endLine: Int, word: String, webView: MPreviewView) {
        guard let note = webView.loadedNote,
              !(note.container == .encryptedTextPack && !note.isUnlocked()) else { return }

        let source = note.content.unloadAttachments().string
        let lines = source.components(separatedBy: "\n")
        let first = PreviewBlockEditHandler.sourceIndex(ofPreviewLine: line, in: note, source: source)
        let last = endLine - line + first

        guard first >= 0, first <= last, last < lines.count else {
            webView.evaluateJavaScript("p2aCancelBlockEdit()", completionHandler: nil)
            return
        }

        let original = lines[first...last].joined(separator: "\n")
        edit = Edit(note: note, id: id, lineRange: first..<(last + 1), previewEndLine: endLine, original: original)

        let args = [id, original.replacingOccurrences(of: "\r", with: ""), word]
        guard let data = try? JSONSerialization.data(withJSONObject: args),
              let json = String(data: data, encoding: .utf8) else { return }
        webView.isEditingBlock = true
        webView.evaluateJavaScript("p2aBeginBlockEdit.apply(null, \(json))", completionHandler: nil)
    }

    private func finish(id: String, save: Bool, text: String, next: [String: Any]?, webView: MPreviewView) {
        webView.isEditingBlock = false
        guard let edit = edit, edit.id == id else { return }
        self.edit = nil
        guard save, let note = edit.note else { return }

        let content = note.content.unloadAttachments()
        let lines = content.string.components(separatedBy: "\n")

        // The note changed in the meantime (for example on disk): don't overwrite it
        guard edit.lineRange.upperBound <= lines.count,
              lines[edit.lineRange].joined(separator: "\n") == edit.original else {
            NSSound.beep()
            webView.load(note: note, force: true)
            return
        }

        var replacement = text
        if edit.original.contains("\r\n") {
            replacement = text.replacingOccurrences(of: "\n", with: "\r\n")
        }
        let location = lines[..<edit.lineRange.lowerBound].reduce(0) { $0 + ($1 as NSString).length + 1 }
        content.replaceCharacters(in: NSRange(location: location, length: (edit.original as NSString).length), with: replacement)
        PreviewBlockEditHandler.save(note: note, content: content, before: lines.joined(separator: "\n"))

        if webView.loadedNote === note {
            // Open the block or cell that was clicked to leave this one; lines below the edit moved
            if let next = next, var line = (next["line"] as? NSNumber)?.intValue,
               let column = (next["column"] as? NSNumber)?.intValue {
                let editedFirst = edit.previewEndLine - edit.lineRange.count + 1
                // Nothing to open when the click was inside the edited block itself
                if line < editedFirst || line > edit.previewEndLine {
                    if line > edit.previewEndLine {
                        line += text.components(separatedBy: "\n").count - edit.lineRange.count
                    }
                    webView.afterLoadScript = "p2aOpenAt(\(line), \(column))"
                }
            }
            webView.load(note: note, force: true)
        }
        ViewController.shared()?.notesTableView.reloadRow(note: note)
    }

    /// 0-based index in the source of a 1-based preview line, or -1 inside the front matter
    private static func sourceIndex(ofPreviewLine line: Int, in note: Note, source: String) -> Int {
        let count = source.components(separatedBy: "\n").count
        let rendered = note.cleanMetaData(content: source).components(separatedBy: "\n").count

        // Preview lines are counted after the front matter, which the preview replaces
        let offset = count - rendered
        let frontMatterLines = offset == 0 && !source.hasPrefix("---\n") ? 0 : frontMatterLineCount(source)
        let index = line - 1 + offset
        return index >= frontMatterLines && index < count ? index : -1
    }

    // MARK: Table cells

    private struct CellEdit {
        weak var note: Note?
        let id: String
        let lineIndex: Int
        let column: Int
        let originalLine: String
    }

    private var cell: CellEdit?

    private func beginCell(id: String, line: Int, column: Int, webView: MPreviewView) {
        guard let note = webView.loadedNote,
              !(note.container == .encryptedTextPack && !note.isUnlocked()) else { return }
        let source = note.content.unloadAttachments().string
        let lines = source.components(separatedBy: "\n")
        let index = PreviewBlockEditHandler.sourceIndex(ofPreviewLine: line, in: note, source: source)

        guard index >= 0, lines[index].contains("|") else {
            webView.evaluateJavaScript("p2aCancelCellEdit('\(id)')", completionHandler: nil)
            return
        }

        let row = lines[index]
        let cells = PreviewBlockEditHandler.tableCells(in: row)
        let text = column < cells.count ? (row as NSString).substring(with: cells[column]).trimmingCharacters(in: .whitespaces) : ""
        cell = CellEdit(note: note, id: id, lineIndex: index, column: column, originalLine: row)

        guard let data = try? JSONSerialization.data(withJSONObject: [id, text.replacingOccurrences(of: "\r", with: "")]),
              let json = String(data: data, encoding: .utf8) else { return }
        webView.isEditingBlock = true
        webView.evaluateJavaScript("p2aBeginCellEdit.apply(null, \(json))", completionHandler: nil)
    }

    private func finishCell(id: String, save: Bool, text: String, webView: MPreviewView) {
        webView.isEditingBlock = false
        guard let edit = cell, edit.id == id else { return }
        cell = nil
        guard save, let note = edit.note else { return }

        let content = note.content.unloadAttachments()
        let lines = content.string.components(separatedBy: "\n")

        // The note changed in the meantime (for example on disk): don't overwrite it
        guard edit.lineIndex < lines.count, lines[edit.lineIndex] == edit.originalLine else {
            NSSound.beep()
            webView.load(note: note, force: true)
            return
        }

        // A cell is one line; a bare | would start a new cell
        var value = ""
        var escaped = false
        for ch in text.replacingOccurrences(of: "\n", with: " ") {
            if ch == "|" && !escaped { value.append("\\") }
            escaped = ch == "\\" && !escaped
            value.append(ch)
        }

        let row = edit.originalLine as NSString
        let hasCR = row.hasSuffix("\r")
        let body = hasCR ? row.substring(to: row.length - 1) as NSString : row
        let cells = PreviewBlockEditHandler.tableCells(in: body as String)
        var newRow: String

        if edit.column < cells.count {
            newRow = body.replacingCharacters(in: cells[edit.column], with: " \(value) ")
        } else {
            // A short row: add the missing cells
            newRow = (body as String).trimmingCharacters(in: .whitespaces)
            if !newRow.hasSuffix("|") || newRow.hasSuffix("\\|") { newRow += " |" }
            for _ in cells.count..<edit.column { newRow += "  |" }
            newRow += " \(value) |"
        }
        if hasCR { newRow += "\r" }

        let location = lines[..<edit.lineIndex].reduce(0) { $0 + ($1 as NSString).length + 1 }
        content.replaceCharacters(in: NSRange(location: location, length: row.length), with: newRow)
        PreviewBlockEditHandler.save(note: note, content: content, before: lines.joined(separator: "\n"))
        ViewController.shared()?.notesTableView.reloadRow(note: note)

        // Show the cell rendered again, without reloading the page
        var html = renderMarkdownHTML(markdown: value) ?? ""
        html = html.trimmingCharacters(in: .whitespacesAndNewlines)
        if html.hasPrefix("<p>") && html.hasSuffix("</p>") {
            html = String(html.dropFirst(3).dropLast(4))
        }
        if let data = try? JSONSerialization.data(withJSONObject: [id, html]),
           let json = String(data: data, encoding: .utf8) {
            webView.evaluateJavaScript("p2aCellSaved.apply(null, \(json))", completionHandler: nil)
        }
    }

    /// Ranges (UTF-16) of the cells of a Markdown table row, between the pipes.
    /// As in GFM, only an escaped pipe (\\|) stays inside a cell, even in code.
    static func tableCells(in row: String) -> [NSRange] {
        let chars = Array(row.utf16)
        let pipe = UInt16(UInt8(ascii: "|")), backslash = UInt16(UInt8(ascii: "\\"))
        let space = UInt16(UInt8(ascii: " ")), tab = UInt16(UInt8(ascii: "\t"))

        var i = 0
        while i < chars.count, chars[i] == space || chars[i] == tab { i += 1 }
        var start = i
        if i < chars.count, chars[i] == pipe { i += 1; start = i }

        var cells: [NSRange] = []
        while i < chars.count {
            let c = chars[i]
            if c == backslash { i += 2; continue }
            if c == pipe {
                cells.append(NSRange(location: start, length: i - start))
                start = i + 1
            }
            i += 1
        }

        // Text after the last pipe is a cell too, unless it is only spaces
        let tail = NSRange(location: start, length: max(0, min(i, chars.count) - start))
        if tail.length > 0, (row as NSString).substring(with: tail).trimmingCharacters(in: .whitespaces).count > 0 {
            cells.append(tail)
        }
        return cells
    }

    // MARK: Undo (⌘Z in the preview)

    private struct Change {
        let before: String
        let after: String
    }

    /// Edits made in the preview, per note file, newest last
    private static var history: [URL: [Change]] = [:]

    private static func save(note: Note, content: NSMutableAttributedString, before: String) {
        var changes = history[note.url] ?? []
        changes.append(Change(before: before, after: content.string))
        history[note.url] = Array(changes.suffix(100))
        note.save(content: content.loadAttachments(note))
    }

    /// Undo the last preview edit of the note. False when there is nothing to undo.
    static func undo(in webView: MPreviewView) -> Bool {
        guard let note = webView.loadedNote, var changes = history[note.url], let last = changes.popLast() else { return false }
        history[note.url] = changes

        // Only if the note is still as that edit left it
        guard note.content.unloadAttachments().string == last.after else {
            history[note.url] = nil
            return false
        }

        let content = NSMutableAttributedString(string: last.before)
        note.save(content: content.loadAttachments(note))
        webView.load(note: note, force: true)
        ViewController.shared()?.notesTableView.reloadRow(note: note)
        return true
    }

    /// Lines taken by a `---` front matter block, closing `---` included
    private static func frontMatterLineCount(_ source: String) -> Int {
        guard source.hasPrefix("---\n"),
              let closing = source.range(of: "\n---\n", range: source.index(source.startIndex, offsetBy: 4)..<source.endIndex) else { return 0 }
        return source[..<closing.upperBound].components(separatedBy: "\n").count - 1
    }
}

