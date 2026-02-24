//
//  AsyncImage.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 07.01.2025.
//

import Core
import SwiftUI

public struct AsyncImage<Content>: View where Content: View {
    @StateObject fileprivate var loader: ImageLoader
    @ViewBuilder private var content: (Core.AsyncImagePhase) -> Content

    fileprivate init(
        url: String?,
        @ViewBuilder content: @escaping (Core.AsyncImagePhase) -> Content
    ) {
        _loader = .init(wrappedValue: ImageLoader(url: url, cacheManager: ImageCacheManager.shared))
        self.content = content
    }

    public var body: some View {
        content(loader.phase).onAppear {
            loader.load()
        }
    }
}

public extension AsyncImage {
    init<Image: View, Placeholder: View>(
        url: String?,
        @ViewBuilder content: @escaping (SwiftUI.Image) -> Image,
        @ViewBuilder placeholder: @escaping () -> Placeholder
    ) where Content == _ConditionalContent<Image, Placeholder> {
        self.init(url: url) { phase in
            switch phase {
            case let .success(image):
                content(image)
            case .empty, .failure:
                placeholder()
            }
        }
    }
}
