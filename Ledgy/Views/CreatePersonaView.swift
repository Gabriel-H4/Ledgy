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
                Button(role: .confirm) {
                    let persona = Persona(name: name)
                    modelContext.insert(persona)
                    dismiss()
                } label: {
                    Label("Create", systemImage: "checkmark")
                }
            }
            ToolbarItem(placement: .destructiveAction) {
                Button(role: .close) {
                    dismiss()
                } label: {
                    Label("Dismiss", systemImage: "xmark")
                }
            }
        }
    }
}
