//
//  SidebarTableRowView.swift
//  FSNotes
//
//  Created by Oleksandr Glushchenko on 4/11/18.
//  Copyright © 2018 Oleksandr Glushchenko. All rights reserved.
//

import Cocoa

class SidebarTableRowView: NSTableRowView {
    // 100note keeps the FSNotes 7.3 selection: blue while the sidebar has focus.
    override var isEmphasized: Bool {
        get { UserDefaultsManagement.liquidGlass ? false : super.isEmphasized }
        set { super.isEmphasized = newValue }
    }
}
