//
//  MainAction.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 29.03.2025.
//

import Core
import Foundation

enum MainAction: CoordinatorAction {
    case didTapedMovie(id: Int)
    case didTapedProfile
}
