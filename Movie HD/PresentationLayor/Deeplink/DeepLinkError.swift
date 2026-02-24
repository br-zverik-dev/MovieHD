//
//  DeepLinkError.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 28.03.2025.
//

import Foundation

public enum DeepLinkError: Error {
    case invalidScheme
    case unknownURL
}

public enum DeepLinkParamsError: Error {
    case missingQueryString
}
