//
//  MovieDeteilsViewModel.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 01.04.2025.
//

import Core
import DesignKit
import Foundation

final actor MovieDeteilsViewModel: MovieDeteilsViewModelInput {
    typealias Event = MovieEvent
    
    enum HandleError: Error {
        case emptyData
        case didAddToFavorites
        case didRemoveFromFavorites
    }
    
    private let service: any MovieDeteilsApi
    private let viewState: any MovieDeteilsViewStateOutput
    private let routing: (any Routing)?
    
    init(
        service: any MovieDeteilsApi,
        viewState: any MovieDeteilsViewStateOutput,
        routing: (any Routing)?
    ) {
        self.service = service
        self.viewState = viewState
        self.routing = routing
    }

    func handleEvent(_ action: Event) async {
        do {
            switch action {
            case .viewDidAppear:
                try await didLoadMovie()
            case .addFavorite:
                try await didAddMoviewToFavorites()
            case .removeFavorite:
                try await didRemoveMovieFromFavorites()
            case .openTrailer:
                try await didOpenTrailer()
            }
        } catch {
            switch error {
            case HandleError.emptyData:
                debugPrint(error.localizedDescription)
                await updatePageState(.error)
            case HandleError.didAddToFavorites, HandleError.didRemoveFromFavorites:
                await updatePageState(.toast(message: error.localizedDescription))
            default:
                print(error.localizedDescription)
            }
        }
    }
}

// MARK: - MovieDeteilsViewModelOutput
extension MovieDeteilsViewModel: MovieDeteilsViewModelOutput {
    func didLoadMovie() async throws  {}
    func didAddMoviewToFavorites() async throws  {}
    func didRemoveMovieFromFavorites() async throws {}
    func didOpenTrailer() async throws  {}
}

// MARK: - Private methode
private extension MovieDeteilsViewModel {
    func updatePageState(_ state: PageStates) async {
        await viewState.updateOnMainThreed {
            $0.pageState = state
        }
    }
}

//MARK: - LocalizedError
extension MovieDeteilsViewModel.HandleError: LocalizedError {
    public var errorDescription: String? {
        switch self {
        case .didAddToFavorites:
            return "Did add to now favorites"
        case .didRemoveFromFavorites:
            return "Did remove now from favorites"
        default:
            return nil
        }
    }
}
