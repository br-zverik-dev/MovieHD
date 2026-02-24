//
//  DependencyContainer.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 29.03.2025.
//

import Core
import Main
import Profile
import Auth
import Details
import SwiftUI

@MainActor
final class DependencyContainer {
    let factory = NavigationControllerFactory()
    let transitions: [Transitionable] = .fade
    lazy var delegate = factory.makeTransitionDelegate(transitions)
    lazy var navigationController = factory.makeNavigationController(delegate: self.delegate)

    let deepLinkHandler = DeepLinkHandler.shared

    private(set) var appCoordinator: AppCoordinator?

    func set(_ coordinator: AppCoordinator) {
        guard appCoordinator == nil else { return }
        appCoordinator = coordinator
    }
}

extension DependencyContainer: CoordinatorFactory {
    func makeMainCoordinator(parent: any Coordinator, widget: WidgetType, language: ListRoute.Language) -> MainCoordinator {
        return MainCoordinator(
            parent: parent,
            navigationController: navigationController,
            widgetType: widget,
            language: language
        )
    }
    
    func makeProfileCoordinator(parent: any Coordinator) -> ProfileCoordinator {
        return ProfileCoordinator(parent: parent, navigationController: navigationController)
    }
    
    func makeMovieDeteilsCoordinator(parent: any Coordinator, movieId id: Int) -> MovieDeteilsCoordinator {
        return MovieDeteilsCoordinator(
            parent: parent,
            navigationController: navigationController,
            startRoute: .deteils,
            id: id
        )
    }
    
    func makeAppCoordinator(window: UIWindow) -> AppCoordinator {
        return AppCoordinator(
            window: window,
            navigationController: navigationController,
            factory: self
        )
    }
    
    func makeAuthCoordinator(parent: any Coordinator) -> AuthCoordinator {
        return AuthCoordinator(parent: parent, navigationController: navigationController)
    }
}
