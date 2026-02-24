//
//  ToastViewModel.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 07.04.2025.
//

import Combine
import SwiftUI

protocol ToastViewModelProtocol: ObservableObject {
    var toasts: [Toast] { get set }
}

final class ToastViewModel: ToastViewModelProtocol {
    @Published var toasts: [Toast] = []
    
    func present(
        title: String,
        symbol: String?,
        tint: Color = .primary,
        isUserInteractionEnabled: Bool = false,
        timing: ToastTime = .medium
    ) {
        toasts.append(
            .init(
                title: title,
                symbol: symbol,
                tint: tint,
                isUserInteractionEnabled: isUserInteractionEnabled,
                timing: timing
            )
        )
    }
}
