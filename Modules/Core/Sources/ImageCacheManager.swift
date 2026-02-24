//
//  ImageCacheManager.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 07.01.2025.
//

import SwiftUI
import SwiftData

public protocol ImageCacheSource: AnyObject {
    /// Insert the image of the specified url in the cache.
    ///
    /// - Parameter id: The image uuid stored in cache.
    /// - Parameter data: A data object for cache.
    /// - Parameter expirationDays: The image expiration days in cache.
    func insert(id: String, data: Data, expirationDays days: Int) throws
    
    /// Returns the image cache model associated with a given url.
    ///
    /// - Parameter id: The image uuid stored in cache.
    /// - Returns: A `CacheImage` from cache, if it exists.
    func get(id: String) throws -> CacheImage?
    
    /// Removes the image of the specified url in the cache.
    ///
    /// - Parameter id: The image uuid stored in cache.
    func remove(id: String) throws
    
    /// Removes all images from the cache.
    func removeAll() throws
}

open class ImageCacheManager {
    @MainActor public static var shared = ImageCacheManager()
    
    /// Separate Context for Cache operations
    let context: ModelContext? = {
        guard let container = try? ModelContainer(for: CacheImage.self) else { return nil }
        let context = ModelContext(container)
        return context
    }()
    
    let cacheLimit: Int
    
    // MARK: - Init
    /// Initializes `ImageCache` instance.
    /// - Parameter cacheLimit: The lifetime of an image stored in cache in seconds. Defaults to 1 week.
    private init(cacheLimit: Int = 7) {
        self.cacheLimit = cacheLimit
        removeExpiredItems()
    }
}

//MARK: - ImageCacheSource
extension ImageCacheManager: ImageCacheSource {
    /// Insert the image of the specified url in the cache.
    /// - Parameter id: The image uuid stored in cache.
    /// - Parameter data: A data object for cache.
    /// - Parameter expirationDays: The image expiration days in cache.
    public func insert(id: String, data: Data, expirationDays days: Int = 7) throws {
        guard let context = context else { return }
        if let model = try get(id: id) {
            context.delete(model)
        }
        
        try verifyLimits()
        
        let calendar = Calendar.current
        let expiration = calendar.date(byAdding: .day, value: days, to: .now) ?? .now
        let model = CacheImage(id: id, data: data, expiratDate: expiration)
        
        context.insert(model)
        try context.save()
    }
    
    /// Returns the image cache model associated with a given url.
    /// - Parameter id: The image uuid stored in cache.
    /// - Returns: A `CacheImage` from cache, if it exists.
    public func get(id: String) throws -> CacheImage? {
        guard let context = context else { return nil }
        
        let predicate = #Predicate<CacheImage> { $0.id == id }
        var descriptor = FetchDescriptor(predicate: predicate)
        descriptor.fetchLimit = 1
        
        if let model = try context.fetch(descriptor).first {
            return model
        }
        return nil
    }
    
    /// Removes the image of the specified url in the cache.
    /// - Parameter id: The image uuid stored in cache.
    public func remove(id: String) throws {
        guard let context = context, let model = try get(id: id) else { return }
        context.delete(model)
        try context.save()
    }
    
    /// Removes all images from the cache.
    public func removeAll() throws {
        guard let context = context else { return }
        let descriptor = FetchDescriptor<CacheImage>()
        try context.enumerate(descriptor) { model in
            context.delete(model)
        }
        
        try context.save()
    }
}

private extension ImageCacheManager {
    /// Clears expired image cache.
    /// The lifetime of an image stored on disk is determined by a constant `expiratDate`.
    func removeExpiredItems() {
        guard let context = context else { return }
        
        let today: Date = .now
        let predicate = #Predicate<CacheImage> { today > $0.expiratDate }
        let descriptor = FetchDescriptor(predicate: predicate)
        
        do {
            try context.enumerate(descriptor) { model in
                context.delete(model)
            }
            try context.save()
        } catch {
            print(error.localizedDescription)
        }
    }
    
    func verifyLimits() throws {
        guard let context = context else { return }
        
        let countDescriptor = FetchDescriptor<CacheImage>()
        let count = try context.fetchCount(countDescriptor)
        
        if count >= cacheLimit {
            var fetchDescriptor = FetchDescriptor<CacheImage>(sortBy: [ .init(\.createdDate, order: .forward)])
            fetchDescriptor.fetchLimit = 1
            
            if let oldModel = try context.fetch(fetchDescriptor).first {
                context.delete(oldModel)
            }
        }
    }
}
