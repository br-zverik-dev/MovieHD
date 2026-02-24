//
//  Coordinator.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 28.03.2025.
//

import Foundation

@MainActor
public protocol Coordinator: AnyObject {
    var parent: Coordinator? { get }
    var childCoordinators: [Coordinator] { get set }
    var name: String { get }

    func handle(_ action: CoordinatorAction)
    func addDependency(child coordinator: Coordinator)
    func removeDependency(for coordinator: Coordinator)
}

public extension Coordinator {
    var name: String {
        return String(describing: type(of: self))
    }
    
    func addDependency(child coordinator: Coordinator) {
        guard !childCoordinators.contains(where: { $0 === coordinator }) else { return }
        childCoordinators.append(coordinator)
    }

    func removeDependency(for coordinator: Coordinator) {
        childCoordinators.removeAll(where: { $0 === coordinator })
    }
}
