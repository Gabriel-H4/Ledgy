//
//  CreatePersonaView.swift
//  Ledgy
//
//  Created by Gabriel Hassebrock on 10/5/25.
//

import SwiftData
import SwiftUI

struct CreatePersonaView: View {

    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext

    @State private var name: String = ""

    var body: some View {
        Form {
            TextField("Name", text: $name)
        }
        .navigationTitle("New Persona")
        .toolbar {
            ToolbarItem(placement: .confirmationAction) {
                ToolbarButtonConfirm(purpose: .createNew) {
                    let persona = Persona(name: name)
                    modelContext.insert(persona)
                    dismiss()
                }
            }
            ToolbarItem(placement: .destructiveAction) {
                ToolbarButtonDismiss {
                    dismiss()
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        CreatePersonaView()
    }
}
