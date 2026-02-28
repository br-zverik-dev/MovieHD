//
//  Constants.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 26.02.2026.
//

import SwiftUI

enum PinPadConstants {
    static let appName = "Movie HD"
    static let pinSize = CGSize(width: 8, height: 8)
    static let iconSize = CGSize(width: 88, height: 88)
    static let buttonSize = CGSize(width: 80, height: 80)
    static let spacing: CGFloat = 16
    static let padding: CGFloat = 16
    static let font = Font.custom("SBSansText-Regular", size: 16)
    static let deleteImage = "delete.left"
    static let highlightCodeColor = Color(red: 254/255, green: 88/255, blue: 0/255)
    static let defaultCodeColor = Color(red: 220/255, green: 220/255, blue: 220/255)
    static let errorCodeColor = Color(red: 219/255, green: 0/255, blue: 0/255)
}
