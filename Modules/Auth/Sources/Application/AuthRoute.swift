//
//  AuthRoute.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 31.03.2025.
//

import Foundation

enum AuthRoute: StackNavigationRoute {
    case auth
    case pinpad
    case loader
    
    var action: TransitionAction {
        return .push(animated: true)
    }
}
