//
//  Movie.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 07.01.2025.
//

import Foundation

public struct Movie: Decodable, Identifiable, Equatable {
    
    public let id: Int
    public let title: String
    public let backdropPath: String?
    public let posterPath: String?
    public let overview: String
    public let voteAverage: Double
    public let voteCount: Int
    public let runtime: Int?
    public let poster: String
    
    public var backdrop: String? {
        return "https://image.tmdb.org/t/p/w500\(String(describing: backdropPath))"
    }
    
//    public var poster: String {
//        return "https://image.tmdb.org/t/p/w500\(String(describing: posterPath))"
//    }
    
    public static func == (lhs: Self, rhs: Self) -> Bool {
        return lhs.id == rhs.id
    }
}

extension Movie {
    static var exsamples: [Movie] = [
        .init(
            id: 0236216,
            title: "The Filth and the Fury",
            backdropPath: nil,
            posterPath: nil,
            overview: "A film about the career of the notorious punk rock band, the Sex Pistols.",
            voteAverage: 15,
            voteCount: 5,
            runtime: nil,
            poster: "https://www.imdb.com/title/tt0236216/mediaviewer/rm949618689/?ref_=tt_ov_i"
        ),
        .init(
            id: 0368711,
            title: "End of the Century",
            backdropPath: nil,
            posterPath: nil,
            overview: "The story of the punk rock band The Ramones.",
            voteAverage: 15,
            voteCount: 5,
            runtime: nil,
            poster: "https://www.imdb.com/title/tt0368711/mediaviewer/rm2378324993/?ref_=tt_ov_i"
        ),
        .init(
            id: 0419434,
            title: "American Hardcore",
            backdropPath: nil,
            posterPath: nil,
            overview: "The story of the punk rock band The Ramones.",
            voteAverage: 15,
            voteCount: 5,
            runtime: nil,
            poster: "https://www.imdb.com/title/tt0419434/mediaviewer/rm530223616/?ref_=tt_ov_i"
        ),
        .init(
            id: 0082252,
            title: "The Decline of Western Civilization",
            backdropPath: nil,
            posterPath: nil,
            overview: "The History of American Punk Rock 1980-1986",
            voteAverage: 15,
            voteCount: 5,
            runtime: nil,
            poster: "https://www.imdb.com/title/tt0082252/mediaviewer/rm2890765824/?ref_=tt_ov_i"
        ),
        .init(
            id: 0138393,
            title: "The Decline of Western Civilization Part III",
            backdropPath: nil,
            posterPath: nil,
            overview: "The Decline of Western Civilization III is a 1998 documentary film that follows the gutter punk lifestyle of homeless teenagers.",
            voteAverage: 15,
            voteCount: 5,
            runtime: nil,
            poster: "https://www.imdb.com/title/tt0138393/mediaviewer/rm3522782721/?ref_=tt_ov_i"
        ),
        .init(
            id: 0086589,
            title: "Suburbia",
            backdropPath: nil,
            posterPath: nil,
            overview: "When household tensions and a sense of worthlessness overcome Evan, he finds escape when he clings with the orphans of a throw-away society.",
            voteAverage: 15,
            voteCount: 5,
            runtime: nil,
            poster: "https://www.imdb.com/title/tt0086589/mediaviewer/rm1428905728/?ref_=tt_ov_i"
        ),
        .init(
            id: 0095385,
            title: "It's Impossible to Learn to Plow by Reading Books",
            backdropPath: nil,
            posterPath: nil,
            overview: "A nameless young character goes into travels to the country, meeting some acquaintances and strangers as well, having banal conversations, dedicating his existence into daily mundane activities. Richard Linklater presents an unconventional narrative, barely composed of dialogue and consisting in observing life and actions.",
            voteAverage: 15,
            voteCount: 5,
            runtime: nil,
            poster: "https://www.imdb.com/title/tt0095385/mediaviewer/rm1480987136/?ref_=tt_ov_i"
        ),
    ]
}
