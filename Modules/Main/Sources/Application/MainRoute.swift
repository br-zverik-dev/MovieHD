//
//  MainRoute.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 29.03.2025.
//

import Foundation

enum MainRoute: StackNavigationRoute {
    case main
    case movie(id: Int)
    case profile
    
    var action: TransitionAction {
        return .push(animated: true)
    }
}
