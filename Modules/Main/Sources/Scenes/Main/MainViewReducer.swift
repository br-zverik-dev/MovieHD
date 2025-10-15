//
//  MainViewReducer.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 28.02.2025.
//
import Foundation

final class MainViewReducer: MainViewReduceInput {
    typealias ViewModel = MainViewModel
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

    func asyncSend(_ action: MainViewModel.Event) async {
        await viewModel.handleEvent(action)
    }
}

fileprivate extension MainViewReducer {
    // Support class for incapsulation of the task.
    private final class Box {
        var task: Task<Void, Never>?
    }
}
