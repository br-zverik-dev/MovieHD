//
//  MainCoordinator.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 29.03.2025.
//

import Core
import HTTP
import SwiftUI
import Details

final
public class MainCoordinator: Routing {
    public weak var parent: (any Coordinator)?
    public var childCoordinators: [any Coordinator] = []
    public let navigationController: UINavigationController
    public let startRoute: MainRoute
    public let widgetType: WidgetType
    public let language: ListRoute.Language
    
    public init(
        parent: Coordinator?,
        navigationController: NavigationController,
        startRoute: MainRoute = .main,
        widgetType: WidgetType,
        language: ListRoute.Language
    ) {
        self.parent = parent
        self.navigationController = navigationController
        self.startRoute = startRoute
        self.widgetType = widgetType
        self.language = language
    }
    
    public func handle(_ action: CoordinatorAction) {
        switch action {
        case let MainAction.didTapedMovie(id):
            show(route: .movie(id: id))
        case MainAction.didTapedProfile:
            show(route: .profile)
        default:
            parent?.handle(action)
        }
    }
}

extension MainCoordinator: RouterViewFactory {
    @ViewBuilder
    public func view(
        for route: MainRoute
    ) -> some View {
        switch route {
        case .main:
            MainAssembly.makeView(language: language, widget: widgetType, routing: self)
        case let .movie(id):
            MovieAssembly.makeView(id: id, routing: self)
        case .profile:
            EmptyView()
        }
    }
}
