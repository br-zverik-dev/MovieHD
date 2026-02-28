//
//  PinPadReducer.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 25.02.2026.
//

import Foundation

final class PinPadReducer: PinPadReducing {
    private let viewModel: PinPadViewModel
    private nonisolated(unsafe) let box = Box()
    
    init(viewModel: PinPadViewModel) {
        self.viewModel = viewModel
    }
    
    deinit {
        box.task?.cancel()
    }
    
    func send(_ event: PinPadEvent) {
        box.task?.cancel()
        box.task = Task(priority: .userInitiated) {
            await viewModel.handleEvent(event)
        }
    }
    
    func asyncSend(_ event: PinPadEvent) async {
        await viewModel.handleEvent(event)
    }
}

//MARK: - Helper
private extension PinPadReducer {
    // Support class for incapsulation of the task.
    private final class Box {
        var task: Task<Void, Never>?
    }
}
