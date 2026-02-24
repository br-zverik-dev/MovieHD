//
//  TransitionAction.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 28.03.2025.
//

import SwiftUI

public enum TransitionAction {
    case push(animated: Bool)
    case present(
        animated: Bool = true,
        modalPresentationStyle: UIModalPresentationStyle = .automatic,
        delegate: UIViewControllerTransitioningDelegate? = nil,
        completion: ComletionHandler? = nil
    )
}
