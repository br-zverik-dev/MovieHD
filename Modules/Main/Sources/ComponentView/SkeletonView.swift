//
//  SkeletonView.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 06.03.2025.
//

import SwiftUI

struct SkeletonView: View {
    @State private var isAnimating = false
    
    var body: some View {
        Rectangle()
            .fill(Color.gray.opacity(0.3))
            .opacity(isAnimating ? 0.5 : 1.0)
            .animation(Animation.easeInOut(duration: 1).repeatForever(autoreverses: true), value: isAnimating)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .onAppear {
                isAnimating = true
            }
            .onDisappear {
                isAnimating = false
            }
    }
}
