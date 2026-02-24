//
//  ProfileCoordinator.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 31.03.2025.
//

import Core
import SwiftUI

final
public class ProfileCoordinator: Routing {
    public weak var parent: (any Coordinator)?
    public var childCoordinators: [any Coordinator] = []
    public let navigationController: UINavigationController
    public let startRoute: ProfileRoute
    
    public init(
        parent: Coordinator?,
        navigationController: NavigationController,
        startRoute: ProfileRoute = .profile
    ) {
        self.parent = parent
        self.navigationController = navigationController
        self.startRoute = startRoute
    }
    
    public func handle(_ action: CoordinatorAction) {}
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
