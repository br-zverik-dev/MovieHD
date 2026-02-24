//
//  DeepLinkHandling.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 28.03.2025.
//

import Core
import Foundation

@MainActor
public protocol DeepLinkHandling {
    var scheme: String { get }
    var universalLinks: Set<DeepLink> { get }
    func link(for url: URL) throws -> DeepLink?
    func params(for url: URL, and keys: Set<String>) throws -> LaunchParameters
}

public extension DeepLinkHandling {
    func link(for url: URL) throws -> DeepLink? {
        guard url.scheme == scheme else {
            throw DeepLinkError.invalidScheme
        }
        guard let action = url.host else {
            throw DeepLinkError.unknownURL
        }
        return universalLinks.first(where: { $0.action == action })
    }
    
    func params(for url: URL, and keys: Set<String>) throws -> LaunchParameters {
        guard keys.count > 0 else { return [:] }
        let components = URLComponents(url: url, resolvingAgainstBaseURL: true)
        
        guard let queryItems = components?.queryItems else {
            throw DeepLinkParamsError.missingQueryString
        }
        return queryItems
            .filter { keys.contains($0.name) }
            .reduce(into: [String: String]()) { result, queryItem in
                result[queryItem.name] = queryItem.value
            }
    }
}
