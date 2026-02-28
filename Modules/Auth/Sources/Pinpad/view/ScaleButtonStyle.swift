//
//  ScaleButtonStyle.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 27.02.2026.
//

import SwiftUI
import Foundation

struct ScaleButtonStyle: ButtonStyle {
    var hapticStyle: UIImpactFeedbackGenerator.FeedbackStyle = .light
    var rippleColor: Color = .gray.opacity(0.25)

    @State private var rippleScale: CGFloat = 0.1
    @State private var rippleOpacity: Double = 0
    
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .overlay(overlay)
            .scaleEffect(configuration.isPressed ? 0.9 : 1.0)
            .opacity(configuration.isPressed ? 0.8 : 1.0)
            .animation(.spring(response: 0.3), value: configuration.isPressed)
            .task(id: configuration.isPressed) {
                await handlePressStream(configuration)
            }
    }
}

private extension ScaleButtonStyle {
    @ViewBuilder
    var overlay: some View {
        Circle()
            .fill(rippleColor)
            .scaleEffect(rippleScale)
            .opacity(rippleOpacity)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
    
    func handlePressStream(
        _ configuration: Configuration
    ) async {
        let haptic = UIImpactFeedbackGenerator(style: hapticStyle)
        haptic.prepare()
        
        let pressStates = AsyncStream<Bool> { continuation in
            continuation.yield(configuration.isPressed)
            continuation.finish()
        }
        
        for await pressed in pressStates {
            if pressed {
                haptic.impactOccurred()
                
                await animatePress(configuration)
            } else {
                await animateRelease()
            }
        }
    }
    
    func animatePress(
        _ configuration: Configuration
    ) async {
        withAnimation(
            .spring(response: 0.2, dampingFraction: 0.6)
        ) {
            rippleScale = 1.0
            rippleOpacity = 0.7
        }
        
        try? await Task.sleep(nanoseconds: 300_000_000)
        guard !Task.isCancelled && configuration.isPressed else { return }
        
        withAnimation(
            .easeInOut(duration: 0.2).repeatForever(autoreverses: true)
        ) {
            rippleScale = 1.1
            rippleOpacity = 0.5
        }
    }
    
    func animateRelease() async {
        withAnimation(
            .spring(response: 0.2)
        ) {
            rippleScale = 1.3
            rippleOpacity = 0
        }
        try? await Task.sleep(nanoseconds: 200_000_000)
        
        guard !Task.isCancelled else { return }
        rippleScale = 0.1
    }
}
