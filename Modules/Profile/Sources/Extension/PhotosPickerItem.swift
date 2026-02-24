//
//  PhotosPickerItem.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 08.04.2025.
//

import PhotosUI
import SwiftUI

extension PhotosPickerItem {
    func loadImage() async throws -> UIImage {
        guard let data = try? await loadTransferable(type: Data.self), let image = UIImage(data: data) else {
            throw NSError(domain: "", code: 0, userInfo: nil)
        }
        return image
    }
}
