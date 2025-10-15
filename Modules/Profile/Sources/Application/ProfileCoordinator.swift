//
//  ProfileCoordinator.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 31.03.2025.
//

import SwiftUI

final class ProfileCoordinator: Routing {
    weak var parent: (any Coordinator)?
    var childCoordinators: [any Coordinator] = []
    let navigationController: UINavigationController
    let startRoute: ProfileRoute
    
    init(
        parent: Coordinator?,
        navigationController: NavigationController,
        startRoute: ProfileRoute = .profile
    ) {
        self.parent = parent
        self.navigationController = navigationController
        self.startRoute = startRoute
    }
    
    func handle(_ action: CoordinatorAction) {}
}

extension ProfileCoordinator: RouterViewFactory {
    @ViewBuilder
    public func view(for route: ProfileRoute) -> some View {
        switch route {
        case .profile:
            EmptyView()
        }
    }
}
