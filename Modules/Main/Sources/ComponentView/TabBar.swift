//
//  TabBar.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 26.03.2025.
//

import Core
import SwiftUI

struct TabBar: View {
    @Binding var activeTab: SearchRoute.Module
    @Namespace private var animationNamespace
    
    var body: some View {
        GeometryReader { _ in
            ScrollViewReader { scrollProxy in
                ScrollView(.horizontal) {
                    HStack(spacing: 8) {
                        ForEach(SearchRoute.Module.allCases) { tab in
                            TabButton(tab: tab, perform: {
                                withAnimation(.bouncy) {
                                    activeTab = tab
                                    scrollProxy.scrollTo(tab.id, anchor: .center)
                                }
                            })
                            .id(tab.id)
                        }
                    }
                    .padding(.trailing, 12)
                }
                .scrollIndicators(.hidden)
                .padding(.horizontal, 12)
                .frame(height: 50)
            }
        }
    }
    
    @ViewBuilder
    private func TabTitle(tab: SearchRoute.Module) -> some View {
        if activeTab == tab {
            Text(tab.name)
        }
    }
    
    @ViewBuilder
    private func TabButton(tab: SearchRoute.Module, perform: @escaping ComletionHandler) -> some View {
        HStack(spacing: 8) {
            Image(systemName: tab.simbolImage)
                .opacity(activeTab != tab ? 1 : 0)
                .overlay {
                    Image(systemName: tab.simbolImage)
                        .symbolVariant(.fill)
                        .opacity(activeTab == tab ? 1 : 0)
                }
            TabTitle(tab: tab)
                .font(.callout)
                .fontWeight(.semibold)
                .lineLimit(1)
        }
        .onTapGesture(perform: perform)
        .foregroundStyle(activeTab == tab ? .white : .gray)
        .frame(maxHeight: .infinity)
        .frame(maxWidth: activeTab == tab ? .infinity : nil)
        .padding(.horizontal, activeTab == tab ? 10 : 20)
        .background {
            Rectangle()
                .fill(activeTab == tab ? tab.color : Color.secondary.opacity(0.1))
        }
        .clipShape(.rect(cornerRadius: 20, style: .continuous))
        .contentShape(.rect)
    }
}

#Preview {
    @Previewable @State var activeTab: SearchRoute.Module = .movie
    TabBar(activeTab: $activeTab)
}
