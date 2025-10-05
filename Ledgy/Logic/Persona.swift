//
//  Persona.swift
//  Ledgy
//
//  Created by Gabriel Hassebrock on 10/2/25.
//

import Foundation
import SwiftData

@Model
public class Persona {
    public var name: String
    
    public init(name: String) {
        self.name = name
    }
}
