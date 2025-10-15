//
//  BaseClient.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 06.01.2025.
//

import Foundation

open class BaseClient<Target: TargetType> {
    
    public init() {}

    public let commonHeaders: HTTPHeaders = [
        //APIkey
    ]
    
    open func request(target: Target) -> HTTPRequest {
        let request = try! HTTPRequest(
            method: target.method,
            target.baseURL.appendingPathComponent(target.path),
            params: target.queryItems,
            body: target.body
        )
        request.security = .acceptSelfSigned
        request.headers = commonHeaders + (target.headers ?? HTTPHeaders.default)
        return request
    }
    
    open func fetch<Model: Decodable>(target: Target) async throws -> Model {
        let request = request(target: target)
        
        guard let response = try? await request.fetch(Model.self) else {
            throw HTTPError(.failedBuildingURLRequest, message: "Can't decode entity \(Model.self) for target \(Target.self)")
        }
        return response
    }
    
    open func fetch(target: Target) async throws {
        let request = request(target: target)
        try await request.fetch()
    }
}
