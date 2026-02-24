//
//  DeeplinkHandler.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 31.03.2025.
//

import Main
import Profile
import Details
import Foundation

struct DeepLinkHandler: DeepLinkHandling {
    static let shared = DeepLinkHandler()

    let scheme = "your.schame"
    let universalLinks: Set<DeepLink> = [
        DeepLink(action: "profile", route: ProfileRoute.profile)
    ]

    private init() {}
}
