//
//  DeepLink.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 28.03.2025.
//

import Core
import Foundation

public struct DeepLink {
    public let action: String
    public let route: NavigationRoute
    public let params: Set<String>

    public init(action: String, route: NavigationRoute, params: Set<String> = []) {
        self.action = action
        self.route = route
        self.params = params
    }
}

// MARK: - Hashable
extension DeepLink: Hashable {
    public static func == (lhs: DeepLink, rhs: DeepLink) -> Bool {
        lhs.action == rhs.action
    }

    public func hash(into hasher: inout Hasher) {
        hasher.combine(action)
    }
}

