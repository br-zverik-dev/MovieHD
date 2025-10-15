//
//  CacheImage.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 07.01.2025.
//

import SwiftUI
import SwiftData

@Model
public class CacheImage: Hashable {
    public var id: String
    public var data: Data
    public var expiratDate: Date
    public var createdDate = Date()
    
    public init(id: String, data: Data, expiratDate: Date) {
        self.id = id
        self.data = data
        self.expiratDate = expiratDate
    }
    
    public static func == (lhs: CacheImage, rhs: CacheImage) -> Bool {
        return lhs.id == rhs.id
    }
    
    public func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}
