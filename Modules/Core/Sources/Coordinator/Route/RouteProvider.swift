//
//  RouteProvider.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 28.03.2025.
//
import Foundation

@MainActor
public protocol RouteProvider {
    var route: NavigationRoute { get }
}
