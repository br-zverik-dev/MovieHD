//
//  NavigationControllerFactory.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 28.03.2025.
//

import Foundation

@MainActor
protocol NavigationControllerCreatable {
    func makeTransitionDelegate(_ transitions: [Transitionable]) -> NavigationControllerTransitionDelegate
    func makeNavigationController(
        isNavigationBarHidden: Bool,
        delegate: NavigationControllerTransitionDelegate?
    ) -> NavigationController
}

@MainActor
public struct NavigationControllerFactory: NavigationControllerCreatable {
    
    public init() {}
    
    public func makeTransitionDelegate(_ transitions: [Transitionable]) -> NavigationControllerTransitionDelegate {
        let transitionHandler = NavigationControllerTransitionHandler(transitions: transitions)
        return NavigationControllerTransitionDelegate(transitionHandler: transitionHandler)
    }

    public func makeNavigationController(
        isNavigationBarHidden: Bool = true,
        delegate: NavigationControllerTransitionDelegate? = nil
    ) -> NavigationController {
        return NavigationController(isNavigationBarHidden: isNavigationBarHidden, delegate: delegate)
    }
}
