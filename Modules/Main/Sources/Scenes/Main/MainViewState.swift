//
//  MainViewState.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 28.02.2025.
//

import Core
import DesignKit
import Foundation

final class MainViewState: MainViewStateInput {
    @Published var pageState: PageStates = .idle
    @Published var widgets: [WidgetModel] = []
    @Published var widgetType: WidgetType
    @Published var searchModule: SearchRoute.Module = .movie
    @Published var searchText: String = ""
    @Published var searchResponse: MovieResponse = .init(page: 0, results: [], totalPages: 0, totalResults: 0)
    
    init(widget widgetType: WidgetType = .main) {
        self.widgetType = widgetType
    }
}
//MARK: - MainViewStateOutput
extension MainViewState: MainViewStateOutput {
    func updateOnMainThreed(_ handler: @MainActor @Sendable (any MainViewStateInput) -> Void) async {
        await MainActor.run {
            handler(self)
        }
    }
}
