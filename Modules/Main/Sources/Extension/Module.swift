//
//  Module.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 26.03.2025.
//

import Core
import HTTP
import SwiftUI

public extension SearchRoute.Module {
    var color: Color {
        switch self {
        case .collection: .blue
        case .company: .cyan
        case .keyWord: .green
        case .movie: .yellow
        case .multi: .red
        case .person: .indigo
        case .tv: .pink
        }
    }
    
    var simbolImage: String {
        switch self {
        case .collection: "building.columns"
        case .company: "fireworks"
        case .keyWord: "key.radiowaves.forward"
        case .movie: "movieclapper"
        case .multi: "perspective"
        case .person: "person"
        case .tv: "tv"
        }
    }
    
    var name: String {
        switch self {
        case .collection: "collection"
        case .company: "company"
        case .keyWord: "search keyword"
        case .movie: "movie"
        case .multi: "multi search"
        case .person: "person"
        case .tv: "tv programm"
        }
    }
}
