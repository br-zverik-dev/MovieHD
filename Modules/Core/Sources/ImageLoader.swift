//
//  ImageLoader.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 07.01.2025.
//

import Combine
import SwiftUI

public enum AsyncImagePhase {
    case empty
    case success(Image)
    case failure(Error)
}

open class ImageLoader: ObservableObject {
    
    @Published public var phase = AsyncImagePhase.empty
    
    private let url: URL?
    private var task: AnyCancellable?
    private var cacheManager: ImageCacheSource
    
    private static let session: URLSession = {
        let configuration = URLSessionConfiguration.default
        configuration.requestCachePolicy = .returnCacheDataElseLoad
        let session = URLSession(configuration: configuration)
        return session
    }()
    
    public init(
        url: String?,
        cacheManager: ImageCacheSource
    ) {
        self.url = URL(string: url ?? "")
        self.cacheManager = cacheManager
    }
    
    deinit {
        cancel()
    }
    
    public func load() {
        guard let url, task == nil else { return }
        let id = url.absoluteString.components(separatedBy: "/").last ?? ""
        if let cache = try? cacheManager.get(id: id), let image = UIImage(data: cache.data) {
            phase = .success(Image(uiImage: image))
        } else {
            task = ImageLoader.session.dataTaskPublisher(for: url)
                .tryMap { [unowned self] in
                    try self.saveToCache($0.data, id: id)
                }
                .receive(on: DispatchQueue.main)
                .sink(receiveCompletion: { [unowned self] in
                    guard case .failure = $0 else { return }
                    phase = .failure(LoaderError.throwCashe)
                }, receiveValue: { [unowned self] image in
                    if let image = image {
                        phase = .success(.init(uiImage: image))
                    } else {
                        phase = .empty
                    }
                })
        }
    }
    
   public func cancel() {
        task?.cancel()
    }

    private func saveToCache(_ data: Data, id: String) throws -> UIImage? {
        let image = UIImage(data: data)
        try cacheManager.insert(id: id, data: data, expirationDays: 7)
        return image
    }
}

public enum LoaderError: Error {
    case failedToDecodeFromData
    case throwCashe
}
