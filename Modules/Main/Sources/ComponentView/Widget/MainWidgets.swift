//
//  MainWidgets.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 03.04.2025.
//

import SwiftUI

struct MainWidgets<Reduce: MainViewReduceInput>: View {
    let reducer: Reduce
    @State var widgets: [WidgetModel]
    
    var body: some View {
        LazyVStack {
            ForEach(widgets) { widget in
                if widget.section == .banner {
                    Banner {
                        AsyncContent(
                            reducer: reducer,
                            movies: widget.response.results,
                            currentPage: widget.response.page) { nextPage in
                                await reducer.asyncSend(.preFeatchData(widget: widget, page: nextPage))
                            }
                            .clipShape(.rect(cornerRadius: 15))
                            .padding(.horizontal, 15)
                    }
                } else {
                    HeaderContent(widget: widget, reducer: reducer) {
                        Carousel {
                            AsyncContent(
                                reducer: reducer,
                                movies: widget.response.results,
                                currentPage: widget.response.page) { nextPage in
                                    await reducer.asyncSend(.preFeatchData(widget: widget, page: nextPage))
                                }
                        }
                        .padding(.horizontal, 10)
                    }
                }
            }
        }
    }
}
