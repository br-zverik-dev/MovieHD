//
//  DetailsRoute.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 07.01.2025.
//

import HTTP
import Foundation

enum DetailsRoute: TargetType {
    case movie(id: Int)
    
    public var baseURL: URL {
        let apiURL = URL(string: "https://example.com/3")!
        return apiURL.appendingPathComponent("movie")
    }
    
    public var path: String {
        switch self {
        case let .movie(id: id):
            return String(describing: id)
        }
    }
    
    public var method: HTTPMethod {
        return .get
    }
    
    public var body: HTTPBody? {
        return nil
    }
    
    public var queryItems: [String : Any]? {
        return nil
    }
    
    public var headers: HTTPHeaders? {
        return .default
    }
}
