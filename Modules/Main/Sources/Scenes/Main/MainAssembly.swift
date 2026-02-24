//
//  MainAssembly.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 01.04.2025.
//

import Core
import HTTP
import SwiftUI

@MainActor
enum MainAssembly {
    @ViewBuilder
    static func makeView(
        language: ListRoute.Language,
        widget: WidgetType,
        routing: (any Routing)? = nil
    ) -> some View {
        let service = MainWorker(language: language)
        let viewState = MainViewState(widget: widget)
        let viewModel = MainViewModel(service: service, viewState: viewState, routing: routing)
        let reducer = MainViewReducer(viewModel: viewModel)
        MainView(reducer: reducer, viewState: viewState)
    }
}
