//
//  PinPadContract.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 25.02.2026.
//

import Cerber
import Combine
import SwiftUI
import Foundation

@MainActor
protocol PinPadViewStateInput: ObservableObject {
    var pageState: PinPadPageState { get set }
    var pinState: PinCodeState { get set }
    var isBiometryEnabled: Bool { get set }
    var biometricType: Cerber.BiometryType { get set }
    var errorMessage: String? { get set }
    var shakeOffset: CGFloat { get set }
}

protocol HandleEvent: Hashable {}

protocol PinPadApi: Sendable {
    func authenticate(userId: String?) async throws -> Bool
}

protocol PinPadViewModelInput: Actor {
    func handleEvent(_ event: PinPadEvent) async
}

protocol PinPadViewStateOutput: AnyObject {
    func updateOnMainThread(
        _ completionHandler: @escaping @Sendable @MainActor (any PinPadViewStateInput) -> Void
    ) async
}

@MainActor
protocol PinPadReducing: Sendable {
    func send(_ event: PinPadEvent)
    func asyncSend(_ event: PinPadEvent) async
}

enum PinPadEvent: HandleEvent {
    case didAppear
    case pinInput(code: String)
    case backspace
    case biometricAuth
    case clearError
    case retryAuth
    case resetPin
    
    var id: Int { hashValue }
    
    static func == (lhs: PinPadEvent, rhs: PinPadEvent) -> Bool {
        lhs.id == rhs.id
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}
