//
//  BannerViewer.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 03.03.2025.
//

import SwiftUI

struct Banner<Subviews: View>: View {
    @ViewBuilder var subviews: Subviews
    @State private var scrollPosition: Int?
    @State private var isScrolling: Bool = false
    @GestureState private var isHoldingScreen: Bool = false
    @State private var timer = Timer.publish(every: autocrollDuration, on: .main, in: .default).autoconnect()
    static var autocrollDuration: CGFloat {
        return 3.8
    }
    
    var body: some View {
        GeometryReader {
            let size = $0.size
            Group(subviews: subviews) { collection in
                ScrollView(.horizontal) {
                    LazyHStack(spacing: 0) {
                        if let lastItem = collection.last {
                            lastItem
                                .frame(width: size.width, height: size.height)
                                .id(-1)
                        }
                        ForEach(collection.indices, id: \.self) { index in
                            collection[index]
                                .frame(width: size.width, height: size.height)
                                .id(index)
                        }
                        if let firstItem = collection.first {
                            firstItem
                                .frame(width: size.width, height: size.height)
                                .id(collection.count)
                        }
                    }
                    .clipShape(.rect(cornerRadius: 15))
                    .scrollTargetLayout()
                }
                .scrollPosition(id: $scrollPosition)
                .scrollTargetBehavior(.paging)
                .scrollIndicators(.hidden)
                .onScrollPhaseChange({ oldPhase, newPhase in
                    isScrolling = newPhase.isScrolling
                    if !isScrolling && scrollPosition == collection.count {
                        scrollPosition = 0
                    }
                    
                    if !isScrolling && scrollPosition == -1 {
                        scrollPosition = collection.count - 1
                    }
                })
                .simultaneousGesture(
                    DragGesture(minimumDistance: 0).updating($isHoldingScreen, body: { _, out, _ in
                        out = true
                    }))
                .onChange(of: isHoldingScreen) { oldValue, newValue in
                    if newValue {
                        timer.upstream.connect().cancel()
                    } else {
                        timer = Timer.publish(every: Self.autocrollDuration, on: .main, in: .default).autoconnect()
                    }
                }
                .onReceive(timer) { _ in
                    guard !isHoldingScreen && !isScrolling else { return }
                    let nextIndex = (scrollPosition ?? 0) + 1
                    withAnimation(.snappy(duration: 0.45, extraBounce: 0)) {
                        scrollPosition = (nextIndex == collection.count + 1) ? 0 : nextIndex
                    }
                }
            }
            .onAppear() {
                scrollPosition = 0
            }
        }
        .frame(height: 220)
    }
}
