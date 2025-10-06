//
//  ButtonPurpose.swift
//  Ledgy
//
//  Created by Gabriel Hassebrock on 10/6/25.
//

import SwiftUI

enum ButtonPurpose {
    case saveEdits
    case createNew
    case confirmDelete
}

extension ButtonPurpose {
    var text: LocalizedStringKey {
        switch self {
        case .saveEdits:
            return "BUTTON_CONFIRM_SAVE"
        case .createNew:
            return "BUTTON_CONFIRM_CREATE"
        case .confirmDelete:
            return "BUTTON_CONFIRM_DELETE"
        }
    }
}
