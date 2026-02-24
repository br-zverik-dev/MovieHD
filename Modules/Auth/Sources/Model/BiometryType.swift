//
//  BiometryType.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 31.03.2025.
//

import Cerber
import SwiftUI
import LocalAuthentication

extension Cerber.BiometryType {
    @ViewBuilder
    var image: some View {
        switch self {
        case .none:
            Image(systemName: "")
        case .touchID:
            Image(systemName: "touchid")
        case .faceID:
            Image(systemName: "faceid")
        }
    }
    
    static var type: Cerber.BiometryType {
        let context = LAContext()
        guard context.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: nil) else { return .none }
        switch context.biometryType {
        case .faceID:
            return .faceID
        case .touchID:
            return .touchID
        default:
            return .none
        }
    }
}
