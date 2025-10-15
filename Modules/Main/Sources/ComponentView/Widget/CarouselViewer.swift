//
//  CarouselViewer.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 03.03.2025.
//

import SwiftUI

struct Carousel<Subview: View>: View {
    @ViewBuilder var subviews: Subview
    
    var body: some View {
        ScrollView(.horizontal) {
            Group(subviews: subviews) { collection in
                LazyHStack {
                    ForEach(collection) { item in
                        GeometryReader {
                            item
                                .aspectRatio(contentMode: .fill)
                                .frame(width: $0.size.width, height: $0.size.height)
                                .clipShape(.rect(cornerRadius: 15))
                        }
                        .frame(width: 120, height: 200)
                        .frame(maxWidth: .infinity)
                    }
                }
            }
        }
        .scrollIndicators(.never)
    }
}

