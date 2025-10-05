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
    
    @State private var isShowingCreateLedgerView: Bool = false
    @State private var isShowingCreatePersonaView: Bool = false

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
                        Text(ledger.name.isEmpty ? "Unnamed Ledger" : ledger.name)
                    }
                }
                .onDelete(perform: deleteItems)
            }
            .navigationTitle("Ledgy")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    EditButton()
                        .disabled(ledgers.isEmpty)
                }
                
                ToolbarItem(placement: .primaryAction) {
                    Menu {
                        
                        Button {
                            isShowingCreateLedgerView = true
                        } label: {
                            Label("Ledger", systemImage: "book")
                        }
                        
                        Button {
                            isShowingCreatePersonaView = true
                        } label: {
                            Label("Persona", systemImage: "person")
                        }
                        
                    } label: {
                        Label("Create", systemImage: "plus")
                    }
                    
                }
            }
            .sheet(isPresented: $isShowingCreateLedgerView) {
                NavigationStack {
                    CreateLedgerView()
                }
            }
            .sheet(isPresented: $isShowingCreatePersonaView) {
                NavigationStack {
                    CreatePersonaView()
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
