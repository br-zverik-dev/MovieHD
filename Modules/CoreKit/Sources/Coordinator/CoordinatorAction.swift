//
//  CoordinatorAction.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 28.03.2025.
//

import Foundation

public protocol CoordinatorAction {
    var name: String { get }
}

public extension CoordinatorAction {
    var name: String {
        return String(describing: type(of: self))
    }
}

public enum Action: CoordinatorAction {
    case done(Any)
    case cancel(Any)
}
