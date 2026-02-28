//
//  PinPadViewState.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 25.02.2026.
//

import Cerber
import Foundation

@MainActor
final class PinPadViewState: PinPadViewStateInput {
    @Published var pageState: PinPadPageState = .idle
    @Published var pinState: PinCodeState = .init()
    @Published var isBiometryEnabled: Bool = false
    @Published var biometricType: Cerber.BiometryType = .none
    @Published var errorMessage: String?
    @Published var shakeOffset: CGFloat = 0
}

extension PinPadViewState: PinPadViewStateOutput {
    func updateOnMainThread(
        _ completionHandler: @escaping @Sendable @MainActor (any PinPadViewStateInput) -> Void
    ) async {
        guard !Task.isCancelled else { return }
        await MainActor.run {
            completionHandler(self)
        }
    }
}
