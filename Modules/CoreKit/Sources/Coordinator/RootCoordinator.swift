//
//  RootCoordinator.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 28.03.2025.
//

import SwiftUI

@MainActor
open class RootCoordinator: Coordinator {

    public let parent: Coordinator? = nil
    public var childCoordinators = [Coordinator]()

    public private(set) var window: UIWindow
    public private(set) var navigationController: NavigationController

    public init(window: UIWindow, navigationController: NavigationController) {
        self.window = window
        self.navigationController = navigationController
        window.rootViewController = self.navigationController
        window.makeKeyAndVisible()
    }
    
    open func start() {}
    open func handle(_ action: CoordinatorAction) {}
}
