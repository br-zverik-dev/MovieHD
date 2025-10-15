//
//  MovieDeteilsCoordinator.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 31.03.2025.
//

import SwiftUI

final class MovieDeteilsCoordinator: Routing {
    
    weak var parent: (any Coordinator)?
    var childCoordinators: [any Coordinator] = []
    let navigationController: UINavigationController
    let startRoute: MovieDeteilsRoute
    let id: Int
    
    init(
        parent: Coordinator?,
        navigationController: NavigationController,
        startRoute: MovieDeteilsRoute = .deteils,
        id: Int
    ) {
        self.id = id
        self.parent = parent
        self.startRoute = startRoute
        self.navigationController = navigationController
    }
    
    func handle(_ action: CoordinatorAction) {}
}

extension MovieDeteilsCoordinator: RouterViewFactory {
    @ViewBuilder
    public func view(for route: MovieDeteilsRoute) -> some View {
        switch route {
        case .deteils:
            MovieAssembly.makeView(id: id, routing: self)
        }
    }
}
