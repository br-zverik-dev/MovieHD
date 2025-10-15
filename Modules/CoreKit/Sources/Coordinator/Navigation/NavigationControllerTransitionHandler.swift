//
//  NavigationControllerTransitionHandler.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 28.03.2025.
//

import UIKit

@MainActor
struct NavigationControllerTransitionHandler {
    
    let transitions: [Transitionable]

    func navigationController(
        _ navigationController: UINavigationController,
        animationControllerFor operation: UINavigationController.Operation,
        from fromVC: UIViewController,
        to toVC: UIViewController
    ) -> UIViewControllerAnimatedTransitioning? {
        guard let from = (fromVC as? RouteProvider)?.route, let to = (toVC as? RouteProvider)?.route else {
            return nil
        }

        if let transition = self.transitions.first(where: {
            $0.isEligible(from: from, to: to, operation: operation)
        }) {
            return transition
        }

        return nil
    }
}
