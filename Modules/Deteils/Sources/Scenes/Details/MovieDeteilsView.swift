//
//  MovieDeteilsView.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 19.03.2025.
//

import SwiftUI

struct MovieDeteilsView<
    ViewState: MovieDeteilsViewStateInput,
    Reducer: MovieDeteilsReducerInput
>: View where ViewState: ObservableObject, Reducer: Sendable {
    let reducer: Reducer
    @ObservedObject var viewState: ViewState
    var body: some View {
        LazyVStack {
            
        }
        .task {
            await reducer.asyncSend(.viewDidAppear)
        }
        .errorView(pageState: $viewState.pageState) {
            reducer.send(.viewDidAppear)
        }
    }
}

#Preview {
    @Previewable let id = 1234
    MovieAssembly.makeView(id: id)
}
