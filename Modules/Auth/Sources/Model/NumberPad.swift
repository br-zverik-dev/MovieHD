//
//  NumberPad.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 31.03.2025.
//

import SwiftUI

struct NumberPad: Equatable, Sendable {
    var values: Array<[String]> = [
        ["1", "2", "3"],
        ["4", "5", "6"],
        ["7", "8", "9"],
        [RelatedButton.biometric.rawValue, "0", RelatedButton.backspace.rawValue]
    ]
}

enum RelatedButton: String {
    case biometric, backspace
}
