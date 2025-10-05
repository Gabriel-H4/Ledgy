//
//  LedgerItem.swift
//  Ledgy
//
//  Created by Gabriel Hassebrock on 10/2/25.
//

import Foundation
import SwiftData

@Model
public class LedgerItem {
    public var name: String
    public var totalCost: Double
    public var personasResponsible: [Persona]
    
    public init(name: String = "New Item", totalCost: Double = 0.0, personasResponsible: [Persona] = []) {
        self.name = name
        self.totalCost = totalCost
        self.personasResponsible = personasResponsible
    }
}
