//
//  MovieDeteilsRoute.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 31.03.2025.
//

import Core
import Foundation

public enum MovieDeteilsRoute: StackNavigationRoute {
    case deteils
    
    public var action: TransitionAction {
        return .push(animated: true)
    }
}
