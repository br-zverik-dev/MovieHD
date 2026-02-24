//
//  ListRoute.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 06.01.2025.
//

import HTTP
import Foundation

public enum ListRoute: TargetType {
    
    case list(module: Module, page: Int, language: Language)
    
    public enum Module: String {
        case topRated = "top_rated"
        case nowPlaying = "now_playing"
        case popular = "popular"
        case upcoming = "upcoming"
    }
    
    public enum Language: String, Hashable {
        case ru = "RU"
        case en = "en-US"
    }
        
    public var baseURL: URL {
        return URL(string: "https://api.themoviedb.org/3")!
    }
    
    public var path: String {
        switch self {
        case let .list(module: module, page: _, language: _):
            return module.rawValue
        }
    }
    
    public var method: HTTPMethod {
        return .get
    }
    
    public var body: HTTPBody? {
        return nil
    }
    
    public var queryItems: [String : Any]? {
        switch self {
        case let .list(module: _, page: page, language: language):
            return [
                "page": page,
                "language": language.rawValue
            ]
        }
    }
    
    public var headers: HTTPHeaders? {
        return .default
    }
}

extension ListRoute.Module: CaseIterable, Equatable {
    public static func == (lhs: Self, rhs: Self) -> Bool {
        return lhs.rawValue == rhs.rawValue
    }
}
