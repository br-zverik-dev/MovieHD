//
//  TargetType.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 06.01.2025.
//

import Foundation

/// The protocol used to define the specifications for requests
public protocol TargetType {
    /// The target's base `URL`.
    var baseURL: URL { get }

    /// The path to be appended to `baseURL` to form the full `URL`.
    var path: String { get }

    /// The HTTP method used in the request.
    var method: HTTPMethod { get }

    var body: HTTPBody? { get }

    var queryItems: [String: Any]? { get }

    /// The headers to be used in the request.
    var headers: HTTPHeaders? { get }
}
