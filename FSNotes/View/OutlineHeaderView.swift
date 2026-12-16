//
//  OutlineHeaderView.swift
//  FSNotes
//
//  Created by Oleksandr Glushchenko on 7/21/18.
//  Copyright © 2018 Oleksandr Glushchenko. All rights reserved.
//

import Cocoa

class OutlineHeaderView: NSView {

    override func mouseDown(with event: NSEvent) {
        if event.clickCount == 2 {
            AppDelegate.mainWindowController?.handleTitleBarDoubleClick()
        } else {
            super.mouseDown(with: event)
        }
    }

    override var mouseDownCanMoveWindow: Bool {
        return true
    }
}
