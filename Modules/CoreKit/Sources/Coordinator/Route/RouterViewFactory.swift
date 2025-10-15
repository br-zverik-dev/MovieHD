//
//  RouterViewFactory.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 28.03.2025.
//

import SwiftUI

@MainActor
public protocol RouterViewFactory {
    associatedtype Distanation: View
    associatedtype Route: NavigationRoute

    @ViewBuilder func view(for route: Route) -> Distanation
}

extension RouterViewFactory where Self: ObservableObject {
    func hostingController(for route: Route) -> UIHostingController<some View> {
        let view: some View = self.view(for: route)
            .ifLet(route.title) { view, value in
                view.navigationTitle(value)
            }
        return RouteHostingController(
            rootView: view,
            route: route
        )
    }

    func views(for routes: [Route]) -> [UIHostingController<some View>] {
        return routes.map { self.hostingController(for: $0) }
    }
}
