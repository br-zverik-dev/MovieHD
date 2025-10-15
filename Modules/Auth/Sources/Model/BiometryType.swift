//
//  BiometryType.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 31.03.2025.
//

import SwiftUI
import LocalAuthentication

enum BiometryType {
    case none
    case touchID
    case faceID
    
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
    
    static var type: BiometryType {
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
