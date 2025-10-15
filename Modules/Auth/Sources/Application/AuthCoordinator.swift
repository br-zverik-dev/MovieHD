//
//  AuthCoordinator.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 31.03.2025.
//

import SwiftUI
import Combine

@MainActor
final class AuthCoordinator: Routing {
    
    weak var parent: (any Coordinator)?
    var childCoordinators: [any Coordinator] = []
    let navigationController: UINavigationController
    let startRoute: AuthRoute
    
    init(
        parent: Coordinator?,
        navigationController: NavigationController,
        startRoute: AuthRoute = .pinpad
    ) {
        self.parent = parent
        self.navigationController = navigationController
        self.startRoute = startRoute
    }
    
    func handle(_ action: CoordinatorAction) {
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
