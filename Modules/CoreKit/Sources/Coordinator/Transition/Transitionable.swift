//
//  Transitionable.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 28.03.2025.
//

import SwiftUI

@MainActor
public protocol Transitionable: AnyObject, UIViewControllerAnimatedTransitioning {
    func isEligible(
        from fromRoute: NavigationRoute,
        to toRoute: NavigationRoute,
        operation: NavigationOperation
    ) -> Bool
}

extension View {
    @ViewBuilder
    func ifLet<T, Content: View>(_ value: T?, modifier: (Self, T) -> Content) -> some View {
        if let value = value {
            modifier(self, value)
        } else {
            self
        }
    }
}
