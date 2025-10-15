//
//  MovieDeteilsRoute.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 31.03.2025.
//

enum MovieDeteilsRoute: StackNavigationRoute {
    case deteils
    
    var action: TransitionAction {
        return .push(animated: true)
    }
}
