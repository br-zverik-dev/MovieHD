//
//  NavigationRoute.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 28.03.2025.
//

import Foundation

@MainActor
public protocol NavigationRoute {
    var title: String? { get }
    var appearance: RouteAppearance? { get }
    var hidesNavigationBar: Bool? { get }
}

@MainActor
public protocol StackNavigationRoute: NavigationRoute {
    var action: TransitionAction { get }
    var hidesBackButton: Bool? { get }
}

public extension NavigationRoute {
    var title: String? { return nil }
    var appearance: RouteAppearance? { return nil }
    var hidesNavigationBar: Bool? { return nil }
}

public extension StackNavigationRoute {
    var hidesBackButton: Bool? { nil }
}
