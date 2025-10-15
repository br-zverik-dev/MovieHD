//
//  MovieDeteilsReducer.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 01.04.2025.
//

import Foundation

final class MovieDeteilsReducer: MovieDeteilsReducerInput {
    typealias ViewModel = MovieDeteilsViewModel
    private nonisolated let viewModel: ViewModel
    private nonisolated(unsafe) let box = Box()
    
    init(viewModel: ViewModel) {
        self.viewModel = viewModel
    }
    
    deinit {
        box.task?.cancel()
    }

    func send(_ action: ViewModel.Event) {
        box.task?.cancel()
        box.task = Task(priority: .userInitiated) {
            await viewModel.handleEvent(action)
        }
    }
    
    func asyncSend(_ action: ViewModel.Event) async {
        await viewModel.handleEvent(action)
    }
}

// Support class for incapsulation of the task.
fileprivate extension MovieDeteilsReducer {
    private final class Box {
        var task: Task<Void, Never>?
    }
}
