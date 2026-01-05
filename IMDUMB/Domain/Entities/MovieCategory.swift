//
//  MovieCategory.swift
//  IMDUMB
//
//  Created by Ronald Paz Aguilar on 3/01/26.
//

import Foundation

// MARK: - Movie Category Entity
/// Represents a category of movies (e.g., Popular, Top Rated, Upcoming)
struct MovieCategory {
    let id: String
    let title: String
    let endpoint: String
    var movies: [Movie]
    
    init(id: String, title: String, endpoint: String, movies: [Movie] = []) {
        self.id = id
        self.title = title
        self.endpoint = endpoint
        self.movies = movies
    }
}

// MARK: - Predefined Categories
extension MovieCategory {
    static let popular = MovieCategory(
        id: "popular",
        title: "Popular",
        endpoint: "/movie/popular"
    )
    
    static let topRated = MovieCategory(
        id: "top_rated",
        title: "Top Rated",
        endpoint: "/movie/top_rated"
    )
    
    static let upcoming = MovieCategory(
        id: "upcoming",
        title: "Upcoming",
        endpoint: "/movie/upcoming"
    )
    
    static let nowPlaying = MovieCategory(
        id: "now_playing",
        title: "Now Playing",
        endpoint: "/movie/now_playing"
    )
    
    static var allCategories: [MovieCategory] {
        return [.popular, .topRated, .upcoming, .nowPlaying]
    }
}
