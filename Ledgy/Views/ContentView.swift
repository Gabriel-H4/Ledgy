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
    @Query private var personas: [Persona]
    
    @State private var isShowingCreateLedgerView: Bool = false
    @State private var isShowingCreatePersonaView: Bool = false

    var body: some View {
        NavigationSplitView {
            if(ledgers.isEmpty) {
                Text("Add a new Ledger or Persona to get started!")
            }
            LazyVGrid(columns: [GridItem(.adaptive(minimum: 100), alignment: .center)]) {
                ForEach(personas) { persona in
                    Circle()
                        .fill(Color(.systemFill))
                        .aspectRatio(1/1, contentMode: .fit)
                        .clipped()
                        .padding()
                        .overlay(content: {
                            Text(persona.name.first?.uppercased() ?? "?")
                        })
                }
            }
            .padding()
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
            .navigationTitle("APP_NAME")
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
                        Label("BUTTON_CONFIRM_CREATE", systemImage: "plus")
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
