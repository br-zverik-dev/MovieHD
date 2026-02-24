//
//  MovieDeteilsViewState.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 01.04.2025.
//

import Core
import DesignKit
import Foundation

final class MovieDeteilsViewState: MovieDeteilsViewStateInput {
    @Published var movie: Movie?
    @Published var pageState: PageStates = .idle
}

//MARK: - MovieDeteilsViewStateOutput
extension MovieDeteilsViewState: MovieDeteilsViewStateOutput {
    func updateOnMainThreed(_ handler: @MainActor @Sendable (any MovieDeteilsViewStateInput) -> Void) async {
        await MainActor.run {
            handler(self)
        }
    }
}
