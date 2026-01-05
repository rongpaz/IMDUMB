//
//  MovieRepository.swift
//  IMDUMB
//
//  Created by Ronald Paz Aguilar on 3/01/26.
//

import Foundation

// MARK: - Movie Repository Protocol (Domain Layer)
/// SOLID Principle: Dependency Inversion - Domain defines the contract
/// SOLID Principle: Interface Segregation - Specific interface for movie operations
protocol MovieRepository {
    func fetchMovies(
        for category: MovieCategory,
        page: Int,
        completion: @escaping (Result<[Movie], NetworkError>) -> Void
    )
    
    func fetchMovieDetail(
        movieId: Int,
        completion: @escaping (Result<MovieDetail, NetworkError>) -> Void
    )
}
