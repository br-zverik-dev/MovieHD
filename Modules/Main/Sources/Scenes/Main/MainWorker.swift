//
//  MainWorker.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 08.01.2025.
//

import Core
import HTTP
import Combine
import Foundation

struct MainWorker: MainViewApi {
    let listApi = BaseClient<ListRoute>()
    let searchApi = BaseClient<SearchRoute>()
    let language: ListRoute.Language
    
    init(language: ListRoute.Language) {
        self.language = language
    }
    
    func featchList(_ module: ListRoute.Module) async throws -> MovieResponse {
        try await Task.sleep(seconds: .random(in: 0...3))
        return MovieResponse.exsample1
//        return try await listApi.fetch(target: .list(module: module, page: 1, language: language))
    }
    
    func featchList(page: Int, module: ListRoute.Module) async throws -> MovieResponse {
        try await Task.sleep(seconds: .random(in: 0...3))
        return MovieResponse.exsample2
//        return try await listApi.fetch(target: .list(module: module, page: page, language: language))
    }
    
    func featchSearch(_ searchText: String, page: Int, module: SearchRoute.Module) async throws -> MovieResponse {
        try await Task.sleep(seconds: .random(in: 0...3))
        return MovieResponse.exsample1
//        let target: SearchRoute = .search(searchText: searchText, module: module, pageStart: page, language: language, isAdult: false)
//        return try await searchApi.fetch(target: target)
    }
}
