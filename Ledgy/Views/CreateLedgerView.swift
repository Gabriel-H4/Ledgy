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
            TextField("FIELD_LEDGER_NAME", text: $ledgerTitle)
            DatePicker("FIELD_LEDGER_DATE", selection: $ledgerDate)
        }
        .navigationTitle("VIEW_LEDGER_CREATE_TITLE")
        .toolbar {
            ToolbarItem(placement: .confirmationAction) {
                ToolbarButtonConfirm(purpose: .createNew) {
                    let newLedger = Ledger(
                        name: ledgerTitle.isEmpty ? "DEFAULT_LEDGER_NAME" : ledgerTitle,
                        creationDate: ledgerDate
                    )
                    modelContext.insert(newLedger)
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
        CreateLedgerView()
    }
}
