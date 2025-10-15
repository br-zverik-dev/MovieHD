//
//  Navigator.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 28.03.2025.
//

import SwiftUI

public typealias Routing = Coordinator & Navigator & Sendable
public typealias ComletionHandler = () -> Void
public typealias NavigationOperation = UINavigationController.Operation
public typealias BiometryCompilationHandler = (_ success: Bool, _ error: Error?) -> Void
public typealias LaunchParameters = [String: String]

@MainActor
public protocol Navigator: ObservableObject {
    associatedtype Route: StackNavigationRoute

    var navigationController: UINavigationController { get }
    var startRoute: Route { get }

    func start()
    func show(route: Route)
    func set(routes: [Route], animated: Bool)
    func append(routes: [Route], animated: Bool)
    func pop(animated: Bool)
    func popToRoot(animated: Bool)
    func dismiss(animated: Bool)
}

//MARK: - Public Extension
public extension Navigator where Self: RouterViewFactory {
    var viewControllers: [UIViewController] {
        return navigationController.viewControllers
    }
    var topViewController: UIViewController? {
        return navigationController.topViewController
    }
    var visibleViewController: UIViewController? {
        return navigationController.visibleViewController
    }
    
    func start() {
        show(route: startRoute)
    }
    
    func show(route: Route) {
        let viewController = hostingController(for: route)
        navigationController.isNavigationBarHidden = route.title == nil && route.hidesNavigationBar ?? true
        
        switch route.action {
        case .push(let animated):
            navigationController.pushViewController(viewController, animated: animated)
            
        case .present(let animated, let modalPresentationStyle, let delegate, let completion):
            if let delegate {
                viewController.modalPresentationStyle = .custom
                viewController.transitioningDelegate = delegate
            } else {
                viewController.modalPresentationStyle = modalPresentationStyle
            }
            navigationController.present(viewController, animated: animated, completion: completion)
        }
    }
    
    func set(routes: [Route], animated: Bool = true) {
        let views = views(for: routes)
        updateNavigationBarVisibility(for: routes)
        navigationController.setViewControllers(views, animated: animated)
    }
    
    func append(routes: [Route], animated: Bool = true) {
        let views = views(for: routes)
        updateNavigationBarVisibility(for: routes)
        navigationController.setViewControllers(viewControllers + views, animated: animated)
    }
    
    func pop(animated: Bool = true) {
        navigationController.popViewController(animated: animated)
    }
    
    func popToRoot(animated: Bool = true) {
        if navigationController.presentedViewController != nil {
            navigationController.dismiss(animated: animated)
        }
        navigationController.popToRootViewController(animated: animated)
    }
    
    func dismiss(animated: Bool = true) {
        navigationController.dismiss(animated: animated)
    }
}

//MARK: - Private Extension
private extension Navigator {
    func updateNavigationBarVisibility(for routes: [Route]) {
        let hidesNavigationBar = routes.last?.hidesNavigationBar ?? true
        navigationController.isNavigationBarHidden = routes.last?.title == nil && hidesNavigationBar
    }
}
