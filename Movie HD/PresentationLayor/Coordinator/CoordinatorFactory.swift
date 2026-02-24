//
//  CoordinatorFactory.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 29.03.2025.
//

import Core
import Main
import Auth
import Profile
import Details

@MainActor
protocol CoordinatorFactory {
    func makeMainCoordinator(parent: Coordinator, widget: WidgetType, language: ListRoute.Language) -> MainCoordinator
    func makeProfileCoordinator(parent: Coordinator) -> ProfileCoordinator
    func makeMovieDeteilsCoordinator(parent: Coordinator, movieId id: Int) -> MovieDeteilsCoordinator
    func makeAuthCoordinator(parent: Coordinator) -> AuthCoordinator
}
