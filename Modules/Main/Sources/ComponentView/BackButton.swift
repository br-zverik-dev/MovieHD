//
//  BackButton.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 24.02.2025.
//

import Common
import SwiftUI
import DesignKit

struct BackButton: View {
    @Binding var widgetType: WidgetType
    var body: some View {
        if case .grid = widgetType {
            Button {
                withAnimation(.easeInOut(duration: 0.3)) {
                    widgetType = .main
                }
            } label: {
                ZStack {
                    Circle()
                        .fill(.secondary.opacity(0.1))
                    Image(systemName: Icon.chevron)
                        .font(.caption2)
                        .foregroundColor(.primary)
                        .padding(10)
                        .contentShape(.rect)
                }
            }
        }
    }
}
