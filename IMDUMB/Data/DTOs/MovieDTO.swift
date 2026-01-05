//
//  MovieDTO.swift
//  IMDUMB
//
//  Created by Ronald Paz Aguilar on 3/01/26.
//

import Foundation

// MARK: - Data Transfer Objects (DTOs)
/// DTOs for API responses - Data Layer
/// SOLID Principle: Dependency Inversion - Domain doesn't depend on API structure

// MARK: - Movies Response
struct MoviesResponseDTO: Decodable {
    let page: Int
    let results: [MovieDTO]
    let totalPages: Int
    let totalResults: Int
    
    enum CodingKeys: String, CodingKey {
        case page
        case results
        case totalPages = "total_pages"
        case totalResults = "total_results"
    }
}

// MARK: - Movie DTO
struct MovieDTO: Decodable {
    let id: Int
    let title: String
    let overview: String
    let posterPath: String?
    let backdropPath: String?
    let voteAverage: Double
    let releaseDate: String?
    let genreIds: [Int]
    
    enum CodingKeys: String, CodingKey {
        case id
        case title
        case overview
        case posterPath = "poster_path"
        case backdropPath = "backdrop_path"
        case voteAverage = "vote_average"
        case releaseDate = "release_date"
        case genreIds = "genre_ids"
    }
    
    // MARK: - Mapper to Domain Entity
    /// SOLID Principle: Single Responsibility - DTO is responsible for mapping to domain
    func toDomain() -> Movie {
        return Movie(
            id: id,
            title: title,
            overview: overview,
            posterPath: posterPath,
            backdropPath: backdropPath,
            voteAverage: voteAverage,
            releaseDate: releaseDate,
            genreIds: genreIds
        )
    }
}

// MARK: - Movie Detail Response
struct MovieDetailDTO: Decodable {
    let id: Int
    let title: String
    let overview: String
    let posterPath: String?
    let backdropPath: String?
    let voteAverage: Double
    let releaseDate: String?
    let runtime: Int?
    let genres: [GenreDTO]
    
    enum CodingKeys: String, CodingKey {
        case id, title, overview, runtime, genres
        case posterPath = "poster_path"
        case backdropPath = "backdrop_path"
        case voteAverage = "vote_average"
        case releaseDate = "release_date"
    }
}

// MARK: - Genre DTO
struct GenreDTO: Decodable {
    let id: Int
    let name: String
}

// MARK: - Images Response
struct ImagesResponseDTO: Decodable {
    let id: Int
    let backdrops: [ImageDTO]
    let posters: [ImageDTO]
}

struct ImageDTO: Decodable {
    let filePath: String
    
    enum CodingKeys: String, CodingKey {
        case filePath = "file_path"
    }
}

// MARK: - Credits Response
struct CreditsResponseDTO: Decodable {
    let id: Int
    let cast: [ActorDTO]
}

struct ActorDTO: Decodable {
    let id: Int
    let name: String
    let character: String
    let profilePath: String?
    
    enum CodingKeys: String, CodingKey {
        case id, name, character
        case profilePath = "profile_path"
    }
    
    func toDomain() -> Actor {
        return Actor(
            id: id,
            name: name,
            character: character,
            profilePath: profilePath
        )
    }
}
