//
//  AuthCoordinator.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 31.03.2025.
//

import Core
import SwiftUI
import Combine
import DesignKit

@MainActor
final public class AuthCoordinator: Routing {
    
    public weak var parent: (any Coordinator)?
    public var childCoordinators: [any Coordinator] = []
    public let navigationController: UINavigationController
    public let startRoute: AuthRoute
    
    public init(
        parent: Coordinator?,
        navigationController: NavigationController,
        startRoute: AuthRoute = .pinpad
    ) {
        self.parent = parent
        self.navigationController = navigationController
        self.startRoute = startRoute
    }
    
    public func handle(_ action: CoordinatorAction) {
        switch action {
        case AuthAction.didLoading:
            show(route: .loader)
        case AuthAction.showResetPassword:
            show(route: .auth)
        case AuthAction.showSignup:
            parent?.handle(Action.done(self))
        default:
            parent?.handle(action)
        }
    }
}

// MARK: - RouterViewFactory
extension AuthCoordinator: RouterViewFactory {
    @ViewBuilder
    public func view(for route: AuthRoute) -> some View {
        switch route {
        case .pinpad:
            let worker = AutchWorker()
            let viewModel = PinpadViewModel(worker: worker, coordinator: self)
            PinpadView(viewModel: viewModel)
        case .loader:
            Loader()
        default:
            EmptyView()
        }
    }
}
