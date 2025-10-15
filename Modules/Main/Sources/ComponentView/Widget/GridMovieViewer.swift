//
//  GridViewer.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 01.03.2025.
//
import SwiftUI

struct GridViewer<Subview: View>: View {
    @ViewBuilder var subviews: Subview

    var body: some View {
        Group(subviews: subviews) { collection in
            LazyVGrid(columns: Array(repeating: GridItem(spacing: 10),count: 2), spacing: 10) {
                ForEach(collection) { item in
                    GeometryReader {
                        item
                            .aspectRatio(contentMode: .fill)
                            .frame(width: $0.size.width, height: $0.size.height)
                            .clipShape(.rect(cornerRadius: 15))
                    }
                    .frame(height: 200)
                    .frame(maxWidth: .infinity)
                }
            }
        }
    }
}
