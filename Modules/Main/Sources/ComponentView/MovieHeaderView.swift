//
//  MovieHeaderView.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 07.03.2025.
//

import Core
import SwiftUI

struct HeaderContent<Reducer: MainViewReduceInput, Content: View>: View where Reducer: Sendable {
    @State var widget: WidgetModel
    let reducer: Reducer
    @ViewBuilder let content: Content
    
    var body: some View {
        VStack {
            HStack {
                Text(widget.section.name)
                    .font(.headline)
                    .foregroundStyle(.secondary)
                    .padding(.leading)
                Text("\(widget.response.totalResults)")
                    .foregroundStyle(.primary)
                    .font(.headline)
                Spacer()
                Button {
                    withAnimation(.easeInOut(duration: 0.7)) {
                        reducer.send(.showAllMovies(module: widget.module))
                    }
                } label: {
                    HStack {
                        Text("Show all")
                            .font(.subheadline)
                            .foregroundColor(.green)
                        Image(systemName: "chevron.right")
                            .foregroundColor(.green)
                            .font(.subheadline)
                    }
                }
                .padding(.trailing)
            }
            .padding(.top, 15)
            content
        }
    }
}
