//
//  RouteHostingController.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 28.03.2025.
//

import SwiftUI

@MainActor
public class RouteHostingController<Content: View>: UIHostingController<Content>, RouteProvider {
    public let route: NavigationRoute

    // MARK: - Initialization

    init(rootView: Content, route: NavigationRoute) {
        self.route = route
        super.init(rootView: rootView)
    }

    @objc required dynamic init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    public override func viewDidLoad() {
        if let appearance = route.appearance {
            self.view.backgroundColor = appearance.background
        }

        if let stackRoute = route as? any StackNavigationRoute {
            if let hidesBackButton = stackRoute.hidesBackButton {
                self.navigationItem.setHidesBackButton(hidesBackButton, animated: false)
            }
        }
    }
}
