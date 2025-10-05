//
//  LedgyApp.swift
//  Ledgy
//
//  Created by Gabriel Hassebrock on 10/2/25.
//

import SwiftUI
import SwiftData

@main
struct LedgyApp: App {
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            Ledger.self,
            LedgerItem.self,
            Persona.self,
            Transaction.self
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)

        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(sharedModelContainer)
    }
}
