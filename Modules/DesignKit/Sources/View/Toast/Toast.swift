//
//  Toast.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 07.04.2025.
//

import SwiftUI

struct Toast: Identifiable {
    let id: UUID = .init()
    var title: String
    var symbol: String?
    var tint: Color
    var isUserInteractionEnabled: Bool
    var timing: ToastTime = .medium
}
