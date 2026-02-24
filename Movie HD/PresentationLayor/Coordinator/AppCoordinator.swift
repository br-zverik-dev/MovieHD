//
//  AppCoordinator.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 29.03.2025.
//

import Auth
import Core
import UIKit
import SwiftUI

final class AppCoordinator: RootCoordinator {
    private let factory: CoordinatorFactory
    
    init(
        window: UIWindow,
        navigationController: NavigationController,
        factory: CoordinatorFactory
    ) {
        self.factory = factory
        super.init(window: window, navigationController: navigationController)
    }
    
    override func start() {
        let coordinator = factory.makeAuthCoordinator(parent: self)
        super.addDependency(child: coordinator)
        coordinator.start()
    }

    override func handle(_ action: CoordinatorAction) {
        switch action {
        case Action.done(let coordinator as AuthCoordinator):
            super.removeDependency(for: coordinator)
            showMainFlow()
        default:
            assertionFailure("Unhandled coordinator action: \(action)")
        }
    }
    
    private func showMainFlow() {
        let coordinator = factory.makeMainCoordinator(parent: self, widget: .main, language: .en)
        super.addDependency(child: coordinator)
        coordinator.set(routes: [coordinator.startRoute])
    }
}

//MARK: - CoordinatorDeepLinkHandling
extension AppCoordinator: CoordinatorDeepLinkHandling {
    func handle(_ deepLink: DeepLink, with params: LaunchParameters) {}
}
