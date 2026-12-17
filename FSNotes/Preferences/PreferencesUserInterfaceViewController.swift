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

    override func viewWillAppear() {
        super.viewWillAppear()
        preferredContentSize = NSSize(width: 550, height: 482)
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
