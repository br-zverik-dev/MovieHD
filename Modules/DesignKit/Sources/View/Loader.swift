//
//  Loader.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 08.01.2025.
//

import SwiftUI

public struct Loader: View {
    @State var isAnimating: Bool = false
    let size: CGFloat = 80
    
    public init() {}
    
    public var body: some View {
        ZStack {
            Circle()
                .trim(from: 0, to: 0.7)
                .stroke(.green, lineWidth: 2)
                .frame(width: size, height: size)
                .rotationEffect(.degrees(isAnimating ? 360 : 0))
                .foregroundColor(.green)
                .onAppear() {
                    withAnimation(
                        Animation
                            .linear(duration: 1)
                            .repeatForever(autoreverses: false)) {
                                isAnimating = true
                            }
                }
                .onDisappear() {
                    isAnimating = false
                }
        }
    }
}
