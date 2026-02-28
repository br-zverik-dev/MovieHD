//
//  PinCodeState.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 25.02.2026.
//

import Foundation

struct PinCodeState: Equatable {
    var currentPin: String = ""
    var firstPin: String?
    var mode: PinPadMode = .verification
    
    var isFull: Bool   { currentPin.count == 5 }
    var isEmpty: Bool  { currentPin.isEmpty }
    var dotsCount: Int { currentPin.count }
    
    mutating func reset() {
        currentPin.removeAll()
        firstPin = nil
        mode = .verification
    }
    
    mutating func clearCurrent() {
        currentPin.removeAll()
    }
}
