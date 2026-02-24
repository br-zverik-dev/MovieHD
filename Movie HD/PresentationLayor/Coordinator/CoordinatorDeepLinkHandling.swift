//
//  CoordinatorDeepLinkHandling.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 28.03.2025.
//

import Core
import Foundation

@MainActor
public protocol CoordinatorDeepLinkHandling {
    func handle(_ deepLink: DeepLink, with params: LaunchParameters)
}
