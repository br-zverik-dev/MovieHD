//
//  ToastView.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 07.04.2025.
//

import SwiftUI

struct ToastView: View {
    let size: CGSize
    let toast: Toast
    let completion: () -> Void
    
    @State var animateIn: Bool = false
    @State var animateOut: Bool = false
  
    var body: some View {
        HStack(spacing: 0) {
            if let symbol = toast.symbol {
                Image(systemName: symbol)
                    .font(.title3)
                    .padding(.trailing,10)
            }
            Text(toast.title)
                .lineLimit(1)
        }
        .foregroundStyle(toast.tint)
        .padding(.horizontal,15)
        .padding(.vertical,8)
        .background(
            .background
                .shadow(.drop(color: .primary.opacity(0.06),radius: 5, x: 5, y: 5))
                .shadow(.drop(color: .primary.opacity(0.06),radius: 8, x: -5, y: -5)),
            in: .capsule
        )
        .offset(y: animateIn ? 0: 150)
        .offset(y: !animateOut ? 0: 150)
        .contentShape(.capsule)
        .gesture(
            DragGesture(minimumDistance: 0)
                .onEnded({ value in
                    if (value.translation.height + value.velocity.height) > 100 {
                        animatedOut()
                    }
                })
        )
        .task {
            guard !animateIn else { return }
            withAnimation(.snappy) {
                animateIn = true
            }
            
            try? await Task.sleep(for: .seconds(toast.timing.rawValue))
            animatedOut()
        }
        .frame(maxWidth: size.width * 0.7)
    }
}

private extension ToastView {
    func animatedOut() {
        guard !animateOut else { return }
        withAnimation(.snappy, completionCriteria: .logicallyComplete) {
            animateOut = true
        } completion: {
            completion()
        }
    }
}
