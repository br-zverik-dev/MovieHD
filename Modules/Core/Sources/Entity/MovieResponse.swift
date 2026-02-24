//
//  MovieResponse.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 07.01.2025.
//

import SwiftUI

public struct MovieResponse: Decodable {
    public var page: Int
    public var results: [Movie]
    public let totalPages: Int
    public let totalResults: Int
    
    enum CodingKeys: String, CodingKey {
        case totalPages = "total_pages"
        case totalResults = "total_results"
        case page, results
    }
    
    public init(
        page: Int,
        results: [Movie],
        totalPages: Int,
        totalResults: Int
    ) {
        self.page = page
        self.results = results
        self.totalPages = totalPages
        self.totalResults = totalResults
    }
    
}

// Mock api
public extension MovieResponse {
    static var exsample1: MovieResponse {
        return .init(
            page: 1,
            results: Movie.exsamples,
            totalPages: 2,
            totalResults: 20
        )
    }
    
    static var exsample2: MovieResponse {
        return .init(
            page: 2,
            results: Movie.exsamples,
            totalPages: 2,
            totalResults: 20
        )
    }
}
