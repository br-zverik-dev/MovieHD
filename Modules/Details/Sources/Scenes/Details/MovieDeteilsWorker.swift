//
//  MovieDeteilsWorker.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 01.04.2025.
//

import HTTP
import Core
import Foundation

struct MovieDeteilsWorker: MovieDeteilsApi {
    typealias APIRoute = ListRoute
    var api: BaseClient<APIRoute> = .init()
    let id: Int
    func featchMovie() async throws -> Movie {
        try await Task.sleep(seconds: .random(in: 0...3))
        return MovieResponse.exsample2.results[0]
    }
}
