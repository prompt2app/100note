//
//  NSWindowController+.swift
//  FSNotes
//
//  Created by Oleksandr Hlushchenko on 22.10.2022.
//  Copyright © 2022 Oleksandr Hlushchenko. All rights reserved.
//

import Cocoa

extension NSWindowController {
    public static var lastWindowSize: NSRect? = nil
    
    public func maximizeWindow() {
        let currentSize = window?.frame
        
        if let screen = NSScreen.main {
            let size = NSWindowController.lastWindowSize ?? screen.visibleFrame
            window?.setFrame(size, display: true, animate: true)

            if NSWindowController.lastWindowSize == nil {
                NSWindowController.lastWindowSize = currentSize
            } else {
                NSWindowController.lastWindowSize = nil
            }
        }
    }

    /// Title bar double-click, following System Settings › Desktop & Dock.
    /// Newer macOS stores "Fill" instead of "Maximize"; a missing value means zoom.
    public func handleTitleBarDoubleClick() {
        switch UserDefaults.standard.string(forKey: "AppleActionOnDoubleClick") {
        case "Minimize":
            window?.performMiniaturize(nil)
        case "None", "No Action":
            break
        default:
            maximizeWindow()
        }
    }
}
