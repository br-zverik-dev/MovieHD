//
//  NavigationControllerDelegateProxy.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 28.03.2025.
//

import UIKit

@MainActor
public final class NavigationControllerTransitionDelegate: NSObject, UINavigationControllerDelegate {

    let transitionHandler: NavigationControllerTransitionHandler

    init(transitionHandler: NavigationControllerTransitionHandler) {
        self.transitionHandler = transitionHandler
    }

    public func navigationController(
        _ navigationController: UINavigationController,
        animationControllerFor operation: UINavigationController.Operation,
        from fromVC: UIViewController,
        to toVC: UIViewController
    ) -> UIViewControllerAnimatedTransitioning? {
        return transitionHandler.navigationController(
            navigationController,
            animationControllerFor: operation,
            from: fromVC,
            to: toVC
        )
    }
}
