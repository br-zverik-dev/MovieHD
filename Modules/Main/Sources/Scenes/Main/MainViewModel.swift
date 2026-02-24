//
//  MainViewModel.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 08.01.2025.
//

import Core
import HTTP
import DesignKit
import Foundation

final actor MainViewModel: MainViewModelInput {
    typealias Event = MainEvent
    
    enum HandleError: Error {
        case emptyData
        case errorListsModule
        case errorSerch
        case errorPrefeching
    }

    private let service: MainViewApi
    private let viewState: MainViewStateOutput
    private let routing: (any Routing)?
    private nonisolated(unsafe) var previousWidgetType: WidgetType = .main
    
    init(service: MainViewApi, viewState: MainViewStateOutput, routing: (any Routing)?) {
        self.service = service
        self.viewState = viewState
        self.routing = routing
    }

    func handleEvent(_ event: Event) async {
        do {
            switch event {
            case .viewDidAppear:
                try await featchData()
            case .didSelect(let id):
                await userDidSelect(id: id)
            case .showAllMovies(let module):
                await userModuleShowAll(to: module)
            case .userDidSearch:
                await userShowSearch()
            case .search(let text, let module):
                await cleanSearchResultData()
                try await search(searchText: text, module: module)
            case .preFeatchData(let widget, let nextPage):
                try await featchList(page: nextPage, to: widget)
            case .preFeatchSearchData(let searchText, let module, let page):
                try await featchSearch(searchText: searchText, module: module, page: page)
            case .openProfile:
                await showToProfile()
            case .backToMain:
                await backToMain()
            }
        } catch {
            switch error {
            case HandleError.emptyData:
                debugPrint(error.localizedDescription)
                await updatePageState(.idle)

            case HandleError.errorSerch, HandleError.errorListsModule:
                debugPrint(error.localizedDescription)
                await updatePageState(.error)
           
            default:
                debugPrint(error.localizedDescription)
            }
        }
    }
}

//MARK: - MainViewModelOutput
extension MainViewModel: MainViewModelOutput {
    func cleanSearchResultData() async {
        await viewState.updateOnMainThreed {
            $0.searchResponse = .init(page: 0, results: [], totalPages: 0, totalResults: 0)
        }
    }
    
    func search(searchText: String, module: SearchRoute.Module) async throws {
        guard !searchText.isEmpty, searchText != "" else { return }

        await updatePageState(.loading)
        guard let response = try? await service.featchSearch(searchText, page: 1, module: module) else {
            throw HandleError.errorSerch
        }
        try Task.checkCancellation()
        await viewState.updateOnMainThreed {
            guard !Task.isCancelled else { return }
            $0.pageState = .idle
            $0.searchResponse = response
        }
    }
    
    func search(searchText: String, module: SearchRoute.Module, page: Int) async throws {
        guard let response = try? await service.featchSearch(searchText, page: page, module: module) else {
            throw HandleError.errorPrefeching
        }
        try Task.checkCancellation()
        await viewState.updateOnMainThreed {
            guard !Task.isCancelled else { return }
            $0.searchResponse.results += response.results
        }
    }
    
    func featchData() async throws {
        await updatePageState(.loading)
        let modules = ListRoute.Module.allCases
       
        guard let widgets = try? await featchConcurrentWidgets(modules) else {
            throw HandleError.errorListsModule
        }
        await viewState.updateOnMainThreed {
            $0.pageState = .idle
            $0.widgets = widgets
        }
    }
    
    func featchSearch(searchText: String, module: SearchRoute.Module, page: Int) async throws {
        guard let response = try? await service.featchSearch(searchText, page: page, module: module) else {
            throw HandleError.errorPrefeching
        }
        await viewState.updateOnMainThreed {
            guard !Task.isCancelled else { return }
            $0.searchResponse.results += response.results
            $0.searchResponse.page = response.page
        }
    }
    
    func featchList(page: Int, to widget: WidgetModel) async throws {
        guard let response = try? await service.featchList(page: page, module: widget.module) else {
            throw HandleError.errorPrefeching
        }
        await viewState.updateOnMainThreed({ state in
            let index = state.widgets.firstIndex { $0.id == widget.id }
            guard let index else { return }
            state.widgets[index].response.results.append(contentsOf: response.results)
            state.widgets[index].response.page = response.page
        })
    }
    
    func userModuleShowAll(to module: ListRoute.Module) async {
        await viewState.updateOnMainThreed {
            previousWidgetType = $0.widgetType
            $0.widgetType = .grid(module: module)
        }
    }
    
    func userShowSearch() async {
        await viewState.updateOnMainThreed {
            previousWidgetType = $0.widgetType
            $0.widgetType = .searchlable
        }
    }
    
    func userDidSelect(id: Int) async {
        await routing?.handle(MainAction.didTapedMovie(id: id))
    }
    
    func showToProfile() async {
        await routing?.handle(MainAction.didTapedProfile)
    }
    
    func backToMain() async {
        await viewState.updateOnMainThreed {
            $0.widgetType = previousWidgetType
        }
    }
}

private extension MainViewModel {
    func featchConcurrentWidgets(_ modules: [ListRoute.Module]) async throws -> [WidgetModel] {
        let results = await modules.asyncMap(mode: .concurrent(priority: .userInitiated, parallellism: modules.count)) { module -> WidgetModel? in
            guard let response = try? await self.service.featchList(module) else { return nil }
            return WidgetModel(module: module, response: response, section: .init(module: module))
        }.compactMap { $0 }

        guard !results.isEmpty else {
            throw HandleError.emptyData
        }
        return results
    }

    func updatePageState(_ state: PageStates) async {
        await viewState.updateOnMainThreed {
            $0.pageState = state
        }
    }
}

fileprivate extension Section {
    init(module: ListRoute.Module) {
        switch module {
        case .nowPlaying:
            self = .nowPlaying
        case .popular:
            self = .popular
        case .topRated:
            self = .banner
        case .upcoming:
            self = .upcoming
        }
    }
}
