//
//  ProfileRoute.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 31.03.2025.
//

import Core
import Foundation

public enum ProfileRoute: StackNavigationRoute {
    case profile
    public var action: TransitionAction {
        return .present(animated: true, modalPresentationStyle: .fullScreen, delegate: nil, completion: nil)
    }
}
