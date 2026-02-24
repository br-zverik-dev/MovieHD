//
//  AuthRoute.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 31.03.2025.
//

import Core
import Foundation

public enum AuthRoute: StackNavigationRoute {
    case auth
    case pinpad
    case loader
    
    public var action: TransitionAction {
        return .push(animated: true)
    }
}
