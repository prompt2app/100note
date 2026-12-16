//
//  NoteCellView.swift
//  FSNotes
//
//  Created by Oleksandr Glushchenko on 7/31/17.
//  Copyright © 2017 Oleksandr Glushchenko. All rights reserved.
//

import Cocoa

class NoteCellView: NSTableCellView {

    @IBOutlet var name: NSTextField!
    @IBOutlet var preview: PreviewTextField!
    @IBOutlet var date: NSTextField!
    @IBOutlet var pin: NSImageView!
    
    @IBOutlet weak var titleConstraint: NSLayoutConstraint!
    @IBOutlet weak var imagePreview: NSImageView!
    @IBOutlet weak var imagePreviewSecond: NSImageView!
    @IBOutlet weak var imagePreviewThird: NSImageView!

    public var note: Note?
    public var contentLength: Int = 0
    public var timestamp: Int64?

    private var previewMaximumLineHeight: CGFloat = 12
    private let previewLineSpacing: CGFloat = 3

    public var imageKeys = [String]()
    
    public var tableView: NotesTableView? {
        get {
            guard let vc = ViewController.shared() else { return nil }
            
            return vc.notesTableView
        }
    }

    public static var pinImages = [String: NSImage]()
    public static var pinEncryptedImages = [String: NSImage]()
    public static var pinSharedImages = [String: NSImage]()

    override func prepareForReuse() {
        super.prepareForReuse()
        
        imagePreview.image = nil
        imagePreview.isHidden = true
        
        imagePreviewSecond.image = nil
        imagePreviewSecond.isHidden = true
        
        imagePreviewThird.image = nil
        imagePreviewThird.isHidden = true
        
        imageKeys = []
        
        timestamp = nil
        
        note = nil
        
        name.stringValue = ""
        preview.stringValue = ""
        date.stringValue = ""
        rawPreview = nil
        isInSelectedFolder = false
    }
    
    override func draw(_ dirtyRect: NSRect) {
        super.draw(dirtyRect)

        // Only drawing here: changing fonts, images, constraints or visibility inside draw()
        // forces extra layout and display passes and makes the list slow to switch.
    }

    /// Applies fonts, visibility and preview layout. Called once when the cell is configured.
    public func applyStaticStyle() {
        renderPin()

        if let descriptor = date.font?.fontDescriptor {
            date.font = NSFont.init(descriptor: descriptor, size: 11)
        }

        date.layer?.cornerRadius = 5
        date.isHidden = UserDefaultsManagement.hideDate

        titleConstraint.constant = UserDefaultsManagement.hideDate ? 0 : 5

        if (UserDefaultsManagement.horizontalOrientation) {
            preview.isHidden = true
        } else {
            preview.isHidden = false
        }

        if UserDefaultsManagement.hidePreviewImages || UserDefaultsManagement.horizontalOrientation {
            imagePreview.isHidden = true
            imagePreviewSecond.isHidden = true
            imagePreviewThird.isHidden = true
        }

        applyPreviewStyle()

        if !UserDefaultsManagement.horizontalOrientation && !UserDefaultsManagement.hidePreviewImages {
            self.note?.loadPreviewInfo()
        }
    }

    public func configure(note: Note) {
        self.note = note
    }
    
    func applyPreviewStyle() {
        let additionalHeight = CGFloat(UserDefaultsManagement.cellSpacing)

        guard additionalHeight >= 0 else {
            applyPreviewAttributes()
            return
        }

        let fontName = UserDefaultsManagement.noteFont.fontName
        let previewFontSzie = CGFloat(UserDefaultsManagement.previewFontSize)
        guard let font = NSFont(name: fontName, size: previewFontSzie) else { return }
        self.previewMaximumLineHeight = font.lineHeightCustom

        // vertically align
        var numberOfLines = 0
        var frameY = 0

        if !UserDefaultsManagement.horizontalOrientation && !UserDefaultsManagement.hidePreview {
            var size = CGFloat(0)
            var i = -1

            while true {
                if size > additionalHeight - 8 {
                    break
                }

                i += 1
                if i == 1 {
                    size += previewMaximumLineHeight
                } else {
                    size += previewLineSpacing + previewMaximumLineHeight
                }
            }

            numberOfLines = i
        }

        if numberOfLines > 1 {
            frameY = Int(
                (additionalHeight - previewMaximumLineHeight * CGFloat(numberOfLines) - previewLineSpacing * CGFloat(numberOfLines - 1)) / 2
            )
        } else {
            let lines = numberOfLines > 0 ? numberOfLines : 0
            frameY = Int(
                (additionalHeight - previewMaximumLineHeight * CGFloat(lines)) / 2
            )
        }

        // save margin
        if frameY >= 0 {
            let y = CGFloat(Int(frameY))
            adjustTopMargin(margin: y)
            if UserDefaultsManagement.cellViewFrameOriginY != y {
                UserDefaultsManagement.cellViewFrameOriginY = y
            }
        }

        // apply font and max lines numbers
        applyPreviewAttributes(numberOfLines)
    }
    
    override var backgroundStyle: NSView.BackgroundStyle {
        didSet {
            // Re-tint the folder icon when the row gets or loses selection
            if isInSelectedFolder, backgroundStyle != oldValue, preview.maximumNumberOfLines > 0 {
                applyPreviewAttributes(preview.maximumNumberOfLines)
            }
        }
    }

    /// Preview text without the icon, and whether the note sits directly in the selected folder.
    private var rawPreview: String?
    private var isInSelectedFolder = false

    func applyPreviewAttributes(_ maximumNumberOfLines: Int = 1) {
        let string = PlainMarkdown.plain(rawPreview ?? preview.stringValue)
        let fontName = UserDefaultsManagement.noteFont.fontName

        let previewFontSize = CGFloat(UserDefaultsManagement.previewFontSize)
        guard let font = NSFont(name: fontName, size: previewFontSize) else { return }
        
        let textParagraph = NSMutableParagraphStyle()
        textParagraph.lineSpacing = previewLineSpacing
        textParagraph.maximumLineHeight = previewMaximumLineHeight

        let attribs = [
            NSAttributedString.Key.font: font,
            NSAttributedString.Key.paragraphStyle: textParagraph
        ]

        if maximumNumberOfLines > 0 {
            preview.attributedStringValue = previewString(string, attributes: attribs, font: font)
            preview.maximumNumberOfLines = maximumNumberOfLines
        } else {
            preview.attributedStringValue = NSAttributedString()
            preview.maximumNumberOfLines = -1
        }
    }

    private func previewString(_ string: String, attributes: [NSAttributedString.Key: Any], font: NSFont) -> NSAttributedString {
        guard isInSelectedFolder else {
            return NSAttributedString(string: string, attributes: attributes)
        }

        let result = NSMutableAttributedString()

        let config = NSImage.SymbolConfiguration(pointSize: font.pointSize, weight: .regular)
        if let symbol = NSImage(systemSymbolName: "folder", accessibilityDescription: nil)?.withSymbolConfiguration(config) {
            // Tint by hand so the icon matches the text, white on a selected (blue) row.
            let color: NSColor = backgroundStyle == .emphasized
                ? .alternateSelectedControlTextColor
                : (preview.textColor ?? .secondaryLabelColor)
            let image = NSImage(size: symbol.size, flipped: false) { rect in
                symbol.draw(in: rect)
                color.set()
                rect.fill(using: .sourceAtop)
                return true
            }
            let attachment = NSTextAttachment()
            attachment.image = image
            let h = font.capHeight + 2
            attachment.bounds = CGRect(x: 0, y: (font.capHeight - h) / 2, width: image.size.width * h / image.size.height, height: h)
            let icon = NSMutableAttributedString(attachment: attachment)
            icon.addAttributes(attributes, range: NSRange(location: 0, length: icon.length))
            result.append(icon)
            result.append(NSAttributedString(string: " ", attributes: attributes))
        }

        result.append(NSAttributedString(string: string, attributes: attributes))

        return result
    }

    public func isSelected() -> Bool {
        if let rowView = self.superview as? NSTableRowView, rowView.isSelected, window?.firstResponder == superview?.superview {
            return true
        }

        return false
    }

    public func isAccentColorTint() -> Bool {
        if let rowView = self.superview as? NSTableRowView, !rowView.isSelected {
            return true
        }

        if let rowView = self.superview as? NSTableRowView, rowView.isSelected, window?.firstResponder == superview?.superview {
            return false
        }

        return true
    }

    private static var symbolCache = [String: NSImage]()

    /// SF Symbol images are created once and shared by all rows.
    static func symbol(_ name: String) -> NSImage? {
        if let image = symbolCache[name] { return image }
        guard let image = NSImage(systemSymbolName: name, accessibilityDescription: nil) else { return nil }
        image.isTemplate = true
        symbolCache[name] = image
        return image
    }

    func renderPin() {
        if let note = self.note ?? (objectValue as? Note) {
            if note.isPublished() {
                if #available(macOS 12.0, *), let image = NoteCellView.symbol("globe") {
                    pin.image = image
                    pin.image?.isTemplate = true
                    pin.contentTintColor = .controlAccentColor
                } else {
                    pin.image = NSImage(named: "web")
                    pin.image?.isTemplate = true
                    pin.contentTintColor = .controlAccentColor
                    pin.image?.size = NSSize(width: 14, height: 14)
                }

                pin.isHidden = false
            } else if note.isEncrypted() {
                let systemName = note.isUnlocked() ? "lock.open" : "lock"
                if let image = NoteCellView.symbol(systemName) {
                    pin.image = image
                    pin.image?.isTemplate = true
                    pin.contentTintColor = .controlAccentColor
                }
                pin.isHidden = false
            } else {
                if #available(macOS 12.0, *), let image = NoteCellView.symbol("pin") {
                    pin.image = image
                    pin.image?.isTemplate = true
                    pin.contentTintColor = .controlAccentColor
                } else {
                    pin.image = NSImage(named: "pin")
                    pin.image?.isTemplate = true
                    pin.contentTintColor = .controlAccentColor
                    pin.image?.size = NSSize(width: 20, height: 20)
                }

                pin.isHidden = !note.isPinned
            }
        }
    }

    public func styleImageView(imageView: ImageView) {
        imageView.isHidden = false
        imageView.layer?.borderWidth = 1
        imageView.layer?.borderColor = Color.darkGray.cgColor
        imageView.layer?.cornerRadius = 4
    }

    public func getPreviewImage(imageUrl: URL, note: Note) -> Image? {
        let tempURL = URL(fileURLWithPath: NSTemporaryDirectory()).appendingPathComponent("MainNotesList")

        if !FileManager.default.fileExists(atPath: tempURL.path) {
            try? FileManager.default.createDirectory(at: tempURL, withIntermediateDirectories: false, attributes: nil)
        }

        if let cacheName = imageUrl.absoluteString.addingPercentEncoding(withAllowedCharacters: .urlHostAllowed)?.md5 {

            let file = tempURL.appendingPathComponent(cacheName)
            if FileManager.default.fileExists(atPath: file.path) {
                if let data = try? Data(contentsOf: file), let image = NSImage(data: data) {
                    return image
                }
            }

            do {
                let data = try Data(contentsOf: imageUrl)
                if let image = NSImage(data: data) {
                    let size = CGSize(width: 70, height: 70)

                    if let resized = image.crop(to: size) {
                        let jpegImageData = resized.jpgData
                        try? jpegImageData?.write(to: file, options: .atomic)
                        return resized
                    }
                }
            } catch {
                print(error.localizedDescription)
            }
        }

        return nil
    }

    public func adjustPinPosition() {
        for constraint in self.constraints {
            if constraint.secondAttribute == .leading, let im = constraint.firstItem as? NSImageView {
                if im.identifier?.rawValue == "pin" {
                    if let note = objectValue as? Note, !note.showIconInList() {
                        constraint.constant = -25
                    } else {
                        constraint.constant = 3
                    }
                }
            }
        }
    }

    private func adjustTopMargin(margin: CGFloat) {
        for constraint in self.constraints {
            if constraint.secondAttribute == .top, let item = constraint.firstItem {
                if let firstItem = item as? NSImageView, firstItem.identifier?.rawValue == "pin" {
                    constraint.constant = margin
                    continue
                }

                if item.isKind(of: NameTextField.self) {
                    constraint.constant = margin + 1.5
                    continue
                }

                if let item = item as? NSTextField, item.identifier?.rawValue == "cellDate" {
                    constraint.constant = margin + 3.5
                }
            }
        }
    }

    public func fixTopConstraint(position: Int?, note: Note) {
        guard let tableView = tableView else { return }

        for constraint in self.constraints {
            if ["firstImageTop", "secondImageTop", "thirdImageTop"].contains(constraint.identifier) {
                let ident = constraint.identifier
                let height = position != nil ? tableView.tableView(tableView, heightOfRow: position!) : self.frame.height

                self.removeConstraint(constraint)
                var con = CGFloat(0)

                if note.getTitle() != nil {
                    con += self.name.frame.height
                }

                let isPreviewExist = note.preview.trim().count > 0
                if isPreviewExist {
                    con += 3 + self.preview.frame.height
                }

                var diff = (height - con - 48) / 2
                diff += con

                var imageLink: NSImageView?
                switch constraint.identifier {
                case "firstImageTop":
                    imageLink = self.imagePreview
                case "secondImageTop":
                    imageLink = self.imagePreviewSecond
                case "thirdImageTop":
                    imageLink = self.imagePreviewThird
                default:
                    imageLink = self.imagePreview
                }

                guard let firstItem = imageLink else { continue }

                let secondItem = isPreviewExist ? self.preview : self
                let secondAttribute: NSLayoutConstraint.Attribute = isPreviewExist ? .bottom : .top
                let constant = isPreviewExist ? 6 : diff
                let constr = NSLayoutConstraint(item: firstItem, attribute: .top, relatedBy: .equal, toItem: secondItem, attribute: secondAttribute, multiplier: 1, constant: constant)

                constr.identifier = ident
                self.addConstraint(constr)
            }
        }
    }

    public func attachHeaders(note: Note) {
        if let title = note.getTitle() {
            self.name.stringValue = PlainMarkdown.plain(title)
            self.preview.stringValue = note.preview
        } else {
            self.name.stringValue = ""
            self.preview.stringValue = ""
        }

        self.date.stringValue = note.getDateForLabel()

        // Notes that live directly in the selected folder (not in a subfolder) get an icon
        // in front of the preview (drawn by applyPreviewAttributes)
        rawPreview = self.preview.stringValue
        isInSelectedFolder = isDirectlyInSelectedFolder(note: note)
    }

    private func isDirectlyInSelectedFolder(note: Note) -> Bool {
        guard UserDefaultsManagement.showSubfolderNotes,
              let vc = ViewController.shared(),
              let selected = vc.sidebarOutlineView?.getSelectedProject() else { return false }

        return note.project === selected
    }
}

// MARK: - 100note: notes list shows markdown as plain text


enum PlainMarkdown {
    private static func rx(_ p: String) -> NSRegularExpression { try! NSRegularExpression(pattern: p) }
    private static let rules: [(NSRegularExpression, String)] = [
        (rx("!?\\[([^\\]]*)\\]\\([^)]*\\)"), "$1"),                 // [text](url) → text
        (rx("\\|?[ \\t]*:?-{3,}:?[ \\t]*(\\|[ \\t]*:?-{3,}:?[ \\t]*)+\\|?"), " "), // |---|---| table separator
        (rx("(?<!\\S)([-*_=~])\\1{2,}(?!\\S)"), " "),               // ---- / **** lines
        (rx("\\*\\*(.+?)\\*\\*"), "$1"),
        (rx("__(.+?)__"), "$1"),
        (rx("~~(.+?)~~"), "$1"),
        (rx("`+([^`]+?)`+"), "$1"),
        (rx("(^|\\s)#{1,6}(?=\\s)"), "$1"),                         // # heading marks
        (rx("(^|\\s)>(?=\\s)"), "$1"),                              // > quote
        (rx("(^|\\s)[-*](?=\\s)"), "$1"),                           // - list item
        (rx("(^|\\s)\\[[ xX]\\](?=\\s)"), "$1"),                    // [ ] / [x] task
        (rx("\\s*\\|\\s*"), "  "),                                  // table cell pipes
    ]

    /// Markdown shown as plain text for the notes list (title and preview).
    static func plain(_ text: String) -> String {
        guard text.rangeOfCharacter(from: CharacterSet(charactersIn: "|`*_~#>-[=")) != nil else { return text }
        var s = text
        for (regex, template) in rules {
            s = regex.stringByReplacingMatches(in: s, range: NSRange(s.startIndex..., in: s), withTemplate: template)
        }
        return s.split(whereSeparator: { $0 == " " }).joined(separator: " ").trimmingCharacters(in: .whitespaces)
    }
}
