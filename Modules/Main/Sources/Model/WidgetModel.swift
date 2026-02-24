//
//  WidgetModel.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 27.01.2025.
//

import Core
import HTTP
import Foundation
/// collects widget with payload.
/// - Parameter id: A uuid  identifiable object.
/// - Parameter module: module type of request made.
/// - Parameter response: A data object.
public struct WidgetModel: Identifiable {
    public let id: String = UUID().uuidString
    public let module: ListRoute.Module
    public var response: MovieResponse
    public var section: Section
    public var scrollIndex: Int = 0
}

public enum Section: CaseIterable {
    case banner
    case nowPlaying
    case popular
    case upcoming

    public var name: String {
        switch self {
        case .banner:
            return "Баннер"
        case .nowPlaying:
            return "Now playing"
        case .popular:
            return "Popular"
        case .upcoming:
            return "Up comming"
        }
    }
}

public enum WidgetType: Hashable {
    case main
    case grid(module: ListRoute.Module)
    case searchlable

    public static func == (lhs: WidgetType, rhs: WidgetType) -> Bool {
        switch (lhs, rhs) {
        case (.main, .main):
            return true
        case (.grid(let lhsModule), (.grid(let rhsModule))):
            return lhsModule == rhsModule
        case (.searchlable, .searchlable):
            return true
        default:
            return false
        }
    }
}
