//
//  PreferencesUserInterfaceViewController.swift
//  FSNotes
//
//  Created by Oleksandr Glushchenko on 3/17/19.
//  Copyright © 2019 Oleksandr Glushchenko. All rights reserved.
//

import Cocoa

class PreferencesUserInterfaceViewController: NSViewController {

    @IBOutlet weak var cellSpacing: NSSlider!
    @IBOutlet weak var previewFontSize: NSPopUpButton!
    @IBOutlet weak var hideImagesPreview: NSButton!
    @IBOutlet weak var hidePreview: NSButton!
    @IBOutlet weak var hideCounters: NSButton!
    @IBOutlet weak var showTitlePath: NSButton!
    @IBOutlet weak var hideDate: NSButton!
    @IBOutlet weak var firstLineAsTitle: NSButton!
    @IBOutlet weak var horizontalOrientation: NSButton!
    @IBOutlet weak var showDockIcon: NSButton!
    @IBOutlet weak var showInMenuBar: NSButton!

    private var sortPopup: NSPopUpButton?
    private var sortDirectionPopup: NSPopUpButton?

    override func viewDidLoad() {
        super.viewDidLoad()
        setupSortControls()
    }

    override func viewWillAppear() {
        super.viewWillAppear()
        preferredContentSize = NSSize(width: 550, height: 495)
    }

    override func viewDidAppear() {
        guard let window = self.view.window else { return }
        window.title = NSLocalizedString("Settings", comment: "")

        hidePreview.state = UserDefaultsManagement.hidePreview ? NSControl.StateValue.on : NSControl.StateValue.off

        cellSpacing.doubleValue = Double(UserDefaultsManagement.cellSpacing)

        showDockIcon.state = UserDefaultsManagement.showDockIcon ? .on : .off
        
        showInMenuBar.state = UserDefaultsManagement.showInMenuBar ? .on : .off
        
        previewFontSize.selectItem(withTag: UserDefaultsManagement.previewFontSize)

        hideImagesPreview.state = UserDefaultsManagement.hidePreviewImages ? .on : .off

        hideCounters.state = UserDefaultsManagement.hideCounters ? .on : .off
        showTitlePath.state = UserDefaultsManagement.showTitlePath ? .on : .off

        hideDate.state = UserDefaultsManagement.hideDate ? .on : .off

        firstLineAsTitle.state = UserDefaultsManagement.firstLineAsTitle ? .on : .off
        
        horizontalOrientation.state =
            UserDefaultsManagement
            .horizontalOrientation ? .on : .off

        refreshSortControls()
    }

    // MARK: - 100note: default sort setting in Preferences > Layout

    private func setupSortControls() {
        guard let titleButton: NSView = showTitlePath else { return }

        for constraint in view.constraints {
            if constraint.firstItem as? NSView === view, constraint.firstAttribute == .bottom,
               constraint.secondItem as? NSView === titleButton, constraint.secondAttribute == .bottom {
                constraint.constant = 46
            }
        }

        let label = NSTextField(labelWithString: NSLocalizedString("Default sort", comment: "Preferences, Layout"))
        label.translatesAutoresizingMaskIntoConstraints = false

        let popup = NSPopUpButton(frame: .zero, pullsDown: false)
        popup.translatesAutoresizingMaskIntoConstraints = false
        let options: [(String, SortBy)] = [
            (NSLocalizedString("Modification date", comment: "Sort option"), .modificationDate),
            (NSLocalizedString("Creation date", comment: "Sort option"), .creationDate),
            (NSLocalizedString("Title", comment: "Sort option"), .title),
            (NSLocalizedString("Manual sort", comment: "Sort option"), .manual)
        ]
        for (title, sortBy) in options {
            let item = NSMenuItem(title: title, action: nil, keyEquivalent: "")
            item.representedObject = sortBy.rawValue
            popup.menu?.addItem(item)
        }
        popup.target = self
        popup.action = #selector(changeDefaultSort(_:))

        let directionPopup = NSPopUpButton(frame: .zero, pullsDown: false)
        directionPopup.translatesAutoresizingMaskIntoConstraints = false
        let directions: [(String, Bool)] = [
            (NSLocalizedString("Descending", comment: "Sort direction"), true),
            (NSLocalizedString("Ascending", comment: "Sort direction"), false)
        ]
        for (title, isDescending) in directions {
            let item = NSMenuItem(title: title, action: nil, keyEquivalent: "")
            item.representedObject = isDescending
            directionPopup.menu?.addItem(item)
        }
        directionPopup.target = self
        directionPopup.action = #selector(changeDefaultSortDirection(_:))

        view.addSubview(label)
        view.addSubview(popup)
        view.addSubview(directionPopup)

        NSLayoutConstraint.activate([
            label.leadingAnchor.constraint(equalTo: titleButton.leadingAnchor),
            label.topAnchor.constraint(equalTo: titleButton.bottomAnchor, constant: 12),
            popup.leadingAnchor.constraint(equalTo: label.trailingAnchor, constant: 8),
            popup.centerYAnchor.constraint(equalTo: label.centerYAnchor),
            directionPopup.leadingAnchor.constraint(equalTo: popup.trailingAnchor, constant: 12),
            directionPopup.centerYAnchor.constraint(equalTo: popup.centerYAnchor),
            directionPopup.trailingAnchor.constraint(lessThanOrEqualTo: view.trailingAnchor, constant: -20)
        ])

        sortPopup = popup
        sortDirectionPopup = directionPopup
    }

    private func refreshSortControls() {
        let sort = UserDefaultsManagement.sort

        if let popup = sortPopup,
           let index = popup.itemArray.firstIndex(where: { ($0.representedObject as? String) == sort.rawValue }) {
            popup.selectItem(at: index)
        }

        sortDirectionPopup?.selectItem(at: UserDefaultsManagement.sortDirection ? 0 : 1)
        sortDirectionPopup?.isEnabled = sort != .manual
    }

    @objc private func changeDefaultSort(_ sender: NSPopUpButton) {
        guard let raw = sender.selectedItem?.representedObject as? String,
              let sort = SortBy(rawValue: raw) else { return }

        UserDefaultsManagement.sort = sort
        sortDirectionPopup?.isEnabled = sort != .manual

        guard let vc = ViewController.shared() else { return }
        vc.loadSortBySetting()
        vc.buildSearchQuery()
        vc.updateTable()
    }

    @objc private func changeDefaultSortDirection(_ sender: NSPopUpButton) {
        UserDefaultsManagement.sortDirection = (sender.selectedItem?.representedObject as? Bool) ?? true

        guard let vc = ViewController.shared() else { return }
        vc.buildSearchQuery()
        vc.updateTable()
    }

    @IBAction func changeCellSpacing(_ sender: NSSlider) {
        guard let vc = ViewController.shared() else { return }

        vc.setTableRowHeight()
    }

    @IBAction func changePreview(_ sender: Any) {
        guard let vc = ViewController.shared() else { return }

        UserDefaultsManagement.hidePreview = ((sender as AnyObject).state == NSControl.StateValue.on)
        vc.notesTableView.reloadData()
    }

    @IBAction func hideImagesPreview(_ sender: NSButton) {
        UserDefaultsManagement.hidePreviewImages = sender.state == .on

        guard let vc = ViewController.shared() else { return }
        vc.notesTableView.reloadData()
    }

    @IBAction func changePreviewFontSize(_ sender: NSPopUpButton) {
        guard let tag = sender.selectedItem?.tag else { return }

        UserDefaultsManagement.previewFontSize = tag

        guard let vc = ViewController.shared() else { return }
        vc.notesTableView.reloadData()
    }

    @IBAction func showTitlePath(_ sender: NSButton) {
        UserDefaultsManagement.showTitlePath = sender.state == .on
        for window in NSApp.windows {
            if let evc = window.contentViewController as? EditorViewController, let note = evc.vcEditor?.note {
                evc.updateTitle(note: note)
            }
        }
    }

    @IBAction func hideCounters(_ sender: NSButton) {
        UserDefaultsManagement.hideCounters = sender.state == .on
        ViewController.shared()?.updateCounterVisibility()
    }

    @IBAction func hideDate(_ sender: NSButton) {
        UserDefaultsManagement.hideDate = (sender.state == .on)

        guard let vc = ViewController.shared() else { return }
        vc.notesTableView.reloadData()
    }

    @IBAction func firstLineAsTitle(_ sender: NSButton) {
        UserDefaultsManagement.firstLineAsTitle = (sender.state == .on)

        let storage = Storage.shared()
        for note in storage.noteList {
            note.invalidateCache()
        }

        guard let vc = ViewController.shared() else { return }
        vc.notesTableView.reloadData()
    }
    
    @IBAction func horizontalOrientation(_ sender: NSButton) {
        UserDefaultsManagement.horizontalOrientation = (sender.state == .on)
        
        let task = Process()
        task.launchPath = "/usr/bin/open"
        task.arguments = [Bundle.main.bundlePath]
        try? task.run()

        NSApp.terminate(nil)
    }
    
    @IBAction func showDockIcon(_ sender: NSButton) {
        let isEnabled = sender.state == .on
        UserDefaultsManagement.showDockIcon = isEnabled

        NSApp.setActivationPolicy(isEnabled ? .regular : .accessory)

        // 100note: without a Dock icon the menu bar icon is the way back to the window
        if !isEnabled, !UserDefaultsManagement.showInMenuBar {
            UserDefaultsManagement.showInMenuBar = true
            showInMenuBar.state = .on
            (NSApplication.shared.delegate as? AppDelegate)?.addMenuBar(nil)
        }

        DispatchQueue.main.async {
            NSMenu.setMenuBarVisible(true)
            NSApp.activate(ignoringOtherApps: true)
        }
    }
    
    @IBAction func showInMenuBar(_ sender: NSButton) {
        UserDefaultsManagement.showInMenuBar = sender.state == .on

        guard let appDelegate = NSApplication.shared.delegate as? AppDelegate else { return }

        if sender.state == .off {
            appDelegate.removeMenuBar(nil)

            // Keep a way back to the window: bring the Dock icon back
            if !UserDefaultsManagement.showDockIcon {
                UserDefaultsManagement.showDockIcon = true
                showDockIcon.state = .on
                NSApp.setActivationPolicy(.regular)
            }
            return
        }

        appDelegate.addMenuBar(nil)
    }
}
