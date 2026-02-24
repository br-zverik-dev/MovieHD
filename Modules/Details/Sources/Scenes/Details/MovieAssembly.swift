//
//  MovieAssembly.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 01.04.2025.
//

import Core
import SwiftUI

@MainActor
public enum MovieAssembly {
    @ViewBuilder
    public static func makeView(
        id: Int,
        routing: (any Routing)? = nil
    ) -> some View {
        let service = MovieDeteilsWorker(id: id)
        let viewState = MovieDeteilsViewState()
        let viewModel = MovieDeteilsViewModel(service: service, viewState: viewState, routing: routing)
        let reducer = MovieDeteilsReducer(viewModel: viewModel)
        MovieDeteilsView(reducer: reducer, viewState: viewState)
    }
}
