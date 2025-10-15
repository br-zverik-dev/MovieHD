//
//  ProfileRoute.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 31.03.2025.
//

import Foundation

enum ProfileRoute: StackNavigationRoute {
    case profile
    var action: TransitionAction {
        return .present(animated: true, modalPresentationStyle: .fullScreen, delegate: nil, completion: nil)
    }
}
