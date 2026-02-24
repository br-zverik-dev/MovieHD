//
//  MovieDeteilsCoordinator.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 31.03.2025.
//

import Core
import SwiftUI
import Foundation

final
public class MovieDeteilsCoordinator: Routing {
    
    public weak var parent: (any Coordinator)?
    public var childCoordinators: [any Coordinator] = []
    public let navigationController: UINavigationController
    public let startRoute: MovieDeteilsRoute
    public let id: Int
    
    public init(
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
    
    public func handle(_ action: CoordinatorAction) {}
}

extension MovieDeteilsCoordinator: RouterViewFactory {
    @ViewBuilder
    public func view(
        for route: MovieDeteilsRoute
    ) -> some View {
        switch route {
        case .deteils:
            MovieAssembly.makeView(id: id, routing: self)
        }
    }
}
