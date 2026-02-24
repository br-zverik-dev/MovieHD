//
//  MainViewInterface.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 08.01.2025.
//

import Core
import HTTP
import Combine
import DesignKit

protocol MainViewModelOutput: Actor {
    func featchData() async throws
    func featchList(page: Int, to widget: WidgetModel) async throws
    func userModuleShowAll(to module: ListRoute.Module) async
    func userDidSelect(id: Int) async
    func search(searchText: String, module: SearchRoute.Module) async throws
    func search(searchText: String, module: SearchRoute.Module, page: Int) async throws
    func showToProfile() async
    func backToMain() async
    func userShowSearch() async
    func cleanSearchResultData() async
}

protocol MainViewModelInput: Actor {
    associatedtype Event: HandleEvent
    func handleEvent(_ event: Event) async
}

protocol MainViewStateOutput {
    func updateOnMainThreed(_ handler: @MainActor @Sendable (any MainViewStateInput) -> Void) async
}

protocol MainViewStateInput: ObservableObject {
    var pageState: PageStates { get set }
    var widgets: [WidgetModel] { get set }
    var widgetType: WidgetType { get set }
    var searchModule: SearchRoute.Module { get set }
    var searchText: String { get set }
    var searchResponse: MovieResponse { get set }
}

protocol MainViewReduceInput: Sendable {
    associatedtype ViewModel: MainViewModelInput where ViewModel.Event == MainEvent
    func send(_ action: ViewModel.Event)
    func asyncSend(_ action: ViewModel.Event) async
}

protocol HandleEvent: Hashable {}

protocol MainViewApi {
    func featchList(_ module: ListRoute.Module) async throws -> MovieResponse
    func featchList(page: Int, module: ListRoute.Module) async throws -> MovieResponse
    func featchSearch(_ searchText: String, page: Int, module: SearchRoute.Module) async throws -> MovieResponse
}

enum MainEvent: HandleEvent {
    case viewDidAppear
    case backToMain
    case openProfile
    case userDidSearch
    case didSelect(id: Int)
    case showAllMovies(module: ListRoute.Module)
    case search(text: String, module: SearchRoute.Module)
    case preFeatchData(widget: WidgetModel, page: Int)
    case preFeatchSearchData(searchText: String, module: SearchRoute.Module, page: Int)
}

extension MainEvent: Identifiable {
    var id: Int {
        return self.hashValue
    }
    public static func == (lhs: MainEvent, rhs: MainEvent) -> Bool {
        return lhs.id == rhs.id
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}
