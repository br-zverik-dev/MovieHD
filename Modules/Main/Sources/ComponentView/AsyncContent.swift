//
//  AsyncContent.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 02.04.2025.
//

import Core
import SwiftUI
import DesignKit
import SwiftData

struct AsyncContent<Reduce: MainViewReduceInput>: View {
    let reducer: Reduce
    @State var movies: [Movie]
    @State var currentPage: Int
    let prefetchAction: (Int) async -> Void
    var body: some View {
        ForEach(movies) { movie in
            DesignKit.AsyncImage(url: movie.poster) { image in
                image
                    .resizable()
                    .modelContainer(for: CacheImage.self)
                    .onTapGesture {
                        reducer.send(.didSelect(id: movie.id))
                    }
                    .task {
                        guard movies.last == movie else { return }
                        let nextPage = currentPage + 1
                        await prefetchAction(nextPage)
                    }
            } placeholder: {
                SkeletonView()
            }
        }
    }
}
