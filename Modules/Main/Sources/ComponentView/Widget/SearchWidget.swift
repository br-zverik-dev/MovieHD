//
//  SearchWidget.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 05.04.2025.
//

import Core
import HTTP
import SwiftUI

struct SearchWidget<Reduce: MainViewReduceInput>: View {
    let reducer: Reduce
    let response: MovieResponse
    @Binding var module: SearchRoute.Module
    @Binding var searchText: String
   
    var body: some View {
        GridViewer {
            AsyncContent(
                reducer: reducer,
                movies: response.results,
                currentPage: response.page) { page in
                    await reducer.asyncSend(
                        .preFeatchSearchData(
                            searchText: searchText,
                            module: module,
                            page: page)
                    )
                }
        }
        .padding(15)
        .task {
            await reducer.asyncSend(.search(text: searchText, module: module))
        }
    }
}

