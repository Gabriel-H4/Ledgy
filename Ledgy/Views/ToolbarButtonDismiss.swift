//
//  ToolbarButtonDismiss.swift
//  Ledgy
//
//  Created by Gabriel Hassebrock on 10/6/25.
//

import SwiftUI

struct ToolbarButtonDismiss: View {
    let dismissAction: () -> Void

    var body: some View {
        Button(role: .close) {
            dismissAction()
        } label: {
            Label("BUTTON_DISMISS_VIEW", systemImage: "xmark")
        }
    }
}
