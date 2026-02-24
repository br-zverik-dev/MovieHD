//
//  MovieDeteilsContract.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 01.04.2025.
//

import Core
import HTTP
import SwiftUI
import DesignKit

protocol MovieDeteilsReducerInput: Sendable {
    associatedtype ViewModel: MovieDeteilsViewModelInput where ViewModel.Event == MovieEvent
    func send(_ action: ViewModel.Event)
    func asyncSend(_ action: ViewModel.Event) async
}

protocol MovieDeteilsViewStateInput: ObservableObject {
    var movie: Movie? { get set }
    var pageState: PageStates { get set }
}

protocol MovieDeteilsViewStateOutput: AnyObject {
    func updateOnMainThreed(_ handler: @MainActor @Sendable (any MovieDeteilsViewStateInput) -> Void) async
}

protocol MovieDeteilsViewModelInput: Actor {
    associatedtype Event: MovieDeteilsViewAction
    func handleEvent(_ action: Event) async
}

protocol MovieDeteilsViewModelOutput: Actor {
    func didLoadMovie() async throws 
    func didAddMoviewToFavorites() async throws
    func didRemoveMovieFromFavorites() async throws
    func didOpenTrailer() async throws 
}

protocol MovieDeteilsApi {
    associatedtype APIRoute: TargetType
    var api: BaseClient<APIRoute> { get }
    func featchMovie() async throws -> Movie
}

protocol MovieDeteilsViewAction: Hashable {}

enum MovieEvent: MovieDeteilsViewAction {
    case viewDidAppear
    case addFavorite
    case removeFavorite
    case openTrailer
}

extension MovieEvent: Identifiable {
    var id: Int {
        return self.hashValue
    }
    public static func == (lhs: MovieEvent, rhs: MovieEvent) -> Bool {
        return lhs.id == rhs.id
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}
