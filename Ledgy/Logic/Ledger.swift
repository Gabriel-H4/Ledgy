//
//  Ledger.swift
//  Ledgy
//
//  Created by Gabriel Hassebrock on 10/2/25.
//

import Foundation
import SwiftData

@Model
public class Ledger: Identifiable {
    public var name: String
    public var creationDate: Date
    public var items: [LedgerItem]
    public var transactions: [Transaction]
    
    public var personasResponsible: [Persona] {
        var result: [Persona] = []
        for item in items {
            for persona in item.personasResponsible {
                if !result.contains(where: { $0.name == persona.name }) {
                    result.append(persona)
                }
            }
        }
        return result
    }
    
    public var initialCost: Double {
        items.reduce(0) { $0 + $1.totalCost }
    }
    
    public init(name: String = "New Ledger", creationDate: Date = Date()) {
        self.name = name
        self.creationDate = creationDate
        self.items = []
        self.transactions = []
    }
}
