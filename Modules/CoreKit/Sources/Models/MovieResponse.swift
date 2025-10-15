//
//  MovieResponse.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 07.01.2025.
//

import SwiftUI

public struct MovieResponse: Decodable {
    var page: Int
    var results: [Movie]
    let totalPages: Int
    let totalResults: Int
    
    enum CodingKeys: String, CodingKey {
        case totalPages = "total_pages"
        case totalResults = "total_results"
        case page, results
    }
}

extension MovieResponse {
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
