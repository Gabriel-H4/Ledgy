//
//  ToolbarButtonConfirm.swift
//  Ledgy
//
//  Created by Gabriel Hassebrock on 10/6/25.
//

import SwiftUI

struct ToolbarButtonConfirm: View {
    
    let purpose: ButtonPurpose
    let confirmationAction: () -> Void
    
    var body: some View {
        Button(role: .close) {
            confirmationAction()
        } label: {
            Label(purpose.text, systemImage: "checkmark")
        }
    }
}
