//
//  MovieDetail.swift
//  IMDUMB
//
//  Created by Ronald Paz Aguilar on 3/01/26.
//

import Foundation

// MARK: - Movie Detail Entity
/// Extended movie information for detail screen
struct MovieDetail {
    let id: Int
    let title: String
    let overview: String
    let posterPath: String?
    let backdropPath: String?
    let voteAverage: Double
    let releaseDate: String?
    let runtime: Int?
    let genres: [Genre]
    let images: [String] // Image paths for carousel
    let cast: [Actor]
    
    var posterURL: URL? {
        guard let posterPath = posterPath else { return nil }
        return URL(string: "https://image.tmdb.org/t/p/w500\(posterPath)")
    }
    
    var backdropURL: URL? {
        guard let backdropPath = backdropPath else { return nil }
        return URL(string: "https://image.tmdb.org/t/p/w780\(backdropPath)")
    }
    
    func imageURL(for path: String) -> URL? {
        return URL(string: "https://image.tmdb.org/t/p/w780\(path)")
    }
}

// MARK: - Genre
struct Genre {
    let id: Int
    let name: String
}

// MARK: - Actor
struct Actor {
    let id: Int
    let name: String
    let character: String
    let profilePath: String?
    
    var profileURL: URL? {
        guard let profilePath = profilePath else { return nil }
        return URL(string: "https://image.tmdb.org/t/p/w185\(profilePath)")
    }
}
