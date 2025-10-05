//
//  ContentView.swift
//  Ledgy
//
//  Created by Gabriel Hassebrock on 10/2/25.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var ledgers: [Ledger]

    var body: some View {
        NavigationSplitView {
            if(ledgers.isEmpty) {
                Text("Add a new Ledger to get started!")
            }
            List {
                ForEach(ledgers) { ledger in
                    NavigationLink {
                        Text("Ledger created at \(ledger.creationDate, format: Date.FormatStyle(date: .numeric, time: .standard))")
                    } label: {
                        Text(ledger.name)
                    }
                }
                .onDelete(perform: deleteItems)
            }
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    EditButton()
                }
                ToolbarItem {
                    Button(action: addItem) {
                        Label("Add Item", systemImage: "plus")
                    }
                }
            }
        } detail: {
            Text("Select an item")
        }
    }

    private func addItem() {
        withAnimation {
            let newLedger = Ledger()
            modelContext.insert(newLedger)
        }
    }

    private func deleteItems(offsets: IndexSet) {
        withAnimation {
            for index in offsets {
                modelContext.delete(ledgers[index])
            }
        }
    }
}



#Preview {
    ContentView()
        .modelContainer(for: Ledger.self, inMemory: true)
}
