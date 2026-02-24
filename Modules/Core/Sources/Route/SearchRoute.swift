//
//  SearchRoute.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 07.01.2025.
//

import HTTP
import Foundation

public enum SearchRoute: TargetType {
    case search(
        searchText: String,
        module: Module,
        pageStart: Int = 1,
        language: ListRoute.Language = .en,
        isAdult: Bool = false
    )
    
    public enum Module: String, CaseIterable, Identifiable, Hashable {
        case movie
        case tv
        case multi
        case person
        case collection
        case company
        case keyWord
        
        public var id: String {
            return self.rawValue
        }
    }
    
    public var baseURL: URL {
        let apiURL = URL(string: "https://api.themoviedb.org/3")!
        return apiURL.appendingPathComponent("search")
    }
    
    public var path: String {
        switch self {
        case let .search(searchText: _, module: module, pageStart: _, language: _, isAdult: _):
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
        case let .search(searchText: searchText, module: module, pageStart: pageStart, language: language, isAdult: isAdult):
            var parameters: [String: Any] = ["query": searchText, "page": pageStart]
            
            guard module != .keyWord || module != .company else { return parameters }
            parameters["language"] = language.rawValue
            parameters["include_adult"] = isAdult
          
            return parameters
        }
    }
    
    public var headers: HTTPHeaders? {
        return .default
    }
}
