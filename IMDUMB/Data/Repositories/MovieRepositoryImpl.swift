//
//  MovieRepositoryImpl.swift
//  IMDUMB
//
//  Created by Ronald Paz Aguilar on 3/01/26.
//

import Foundation
import Alamofire

// MARK: - Movie Repository Implementation (Data Layer)
/// SOLID Principle: Single Responsibility - Only handles movie data fetching
/// SOLID Principle: Dependency Inversion - Depends on abstractions (protocols)
final class MovieRepositoryImpl: MovieRepository {
    
    private let networkManager: NetworkManagerProtocol
    
    // MARK: - Dependency Injection
    /// SOLID Principle: Dependency Inversion - Inject dependencies through initializer
    init(networkManager: NetworkManagerProtocol = NetworkManager.shared) {
        self.networkManager = networkManager
    }
    
    // MARK: - Fetch Movies by Category
    func fetchMovies(
        for category: MovieCategory,
        page: Int = 1,
        completion: @escaping (Result<[Movie], NetworkError>) -> Void
    ) {
        let parameters: Parameters = ["page": page]
        
        networkManager.request(
            endpoint: category.endpoint,
            method: .get,
            parameters: parameters
        ) { (result: Result<MoviesResponseDTO, NetworkError>) in
            switch result {
            case .success(let response):
                let movies = response.results.map { $0.toDomain() }
                completion(.success(movies))
                
            case .failure(let error):
                completion(.failure(error))
            }
        }
    }
    
    // MARK: - Fetch Movie Detail
    func fetchMovieDetail(
        movieId: Int,
        completion: @escaping (Result<MovieDetail, NetworkError>) -> Void
    ) {
        // Create a dispatch group to fetch multiple endpoints
        let group = DispatchGroup()
        
        var movieDetailDTO: MovieDetailDTO?
        var imagesDTO: ImagesResponseDTO?
        var creditsDTO: CreditsResponseDTO?
        var fetchError: NetworkError?
        
        // Fetch movie detail
        group.enter()
        networkManager.request(
            endpoint: "/movie/\(movieId)",
            method: .get,
            parameters: nil
        ) { (result: Result<MovieDetailDTO, NetworkError>) in
            switch result {
            case .success(let detail):
                movieDetailDTO = detail
            case .failure(let error):
                fetchError = error
            }
            group.leave()
        }
        
        // Fetch movie images
        group.enter()
        networkManager.request(
            endpoint: "/movie/\(movieId)/images",
            method: .get,
            parameters: nil
        ) { (result: Result<ImagesResponseDTO, NetworkError>) in
            switch result {
            case .success(let images):
                imagesDTO = images
            case .failure:
                // Images are optional, don't set error
                break
            }
            group.leave()
        }
        
        // Fetch movie credits (cast)
        group.enter()
        networkManager.request(
            endpoint: "/movie/\(movieId)/credits",
            method: .get,
            parameters: nil
        ) { (result: Result<CreditsResponseDTO, NetworkError>) in
            switch result {
            case .success(let credits):
                creditsDTO = credits
            case .failure:
                // Credits are optional, don't set error
                break
            }
            group.leave()
        }
        
        // Wait for all requests to complete
        group.notify(queue: .main) {
            if let error = fetchError {
                completion(.failure(error))
                return
            }
            
            guard let detail = movieDetailDTO else {
                completion(.failure(.noData))
                return
            }
            
            // Map to domain entity
            let backdrops = imagesDTO?.backdrops.map { $0.filePath } ?? []
            let posters = imagesDTO?.posters.map { $0.filePath } ?? []

            let imagePaths = Array((backdrops + posters).prefix(10))
            let cast = (creditsDTO?.cast.prefix(10).map { $0.toDomain() }) ?? []
            
            let movieDetail = MovieDetail(
                id: detail.id,
                title: detail.title,
                overview: detail.overview,
                posterPath: detail.posterPath,
                backdropPath: detail.backdropPath,
                voteAverage: detail.voteAverage,
                releaseDate: detail.releaseDate,
                runtime: detail.runtime,
                genres: detail.genres.map { Genre(id: $0.id, name: $0.name) },
                images: imagePaths,
                cast: cast
            )
            
            completion(.success(movieDetail))
        }
    }
}
