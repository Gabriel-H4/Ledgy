//
//  CreateLedgerView.swift
//  Ledgy
//
//  Created by Gabriel Hassebrock on 10/5/25.
//

import SwiftData
import SwiftUI

struct CreateLedgerView: View {
    
    @State private var ledgerTitle: String = ""
    @State private var ledgerDate: Date = Date()
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext
    
    var body: some View {
        Form {
            TextField("Ledger Name", text: $ledgerTitle)
            DatePicker("Ledger Date", selection: $ledgerDate)
        }
        .navigationTitle("New Ledger")
        .toolbar {
            ToolbarItem(placement: .confirmationAction) {
                Button(role: .confirm) {
                    let newLedger = Ledger(
                        name: ledgerTitle,
                        creationDate: ledgerDate
                    )
                    modelContext.insert(newLedger)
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

#Preview {
    CreateLedgerView()
}
