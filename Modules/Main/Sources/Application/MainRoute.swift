//
//  MainRoute.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 29.03.2025.
//

import Core
import Foundation

public enum MainRoute: StackNavigationRoute {
    case main
    case movie(id: Int)
    case profile
    
    public var action: TransitionAction {
        return .push(animated: true)
    }
}
