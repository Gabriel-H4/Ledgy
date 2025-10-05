//
//  Transaction.swift
//  Ledgy
//
//  Created by Gabriel Hassebrock on 10/5/25.
//

import Foundation
import SwiftData

@Model
public class Transaction {
    private(set) var personaPaying: Persona
    private(set) var personaReceiving: Persona
    private(set) var date: Date
    public var value: Double
    
    public init(payor: Persona, receiver: Persona, date: Date, value: Double) {
        self.personaPaying = payor
        self.personaReceiving = receiver
        self.date = date
        self.value = value
    }
}
