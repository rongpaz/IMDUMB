//
//  CategoriesRepositoryFacade.swift
//  IMDUMB
//
//  Created by Ronald Paz Aguilar on 5/01/26.
//

import UIKit

final class CategoriesRepositoryFacade: CategoriesRepository {

    private let mockRepository: CategoriesRepository
    private let movieRepository: MovieRepository

    init(
        mockRepository: CategoriesRepository,
        movieRepository: MovieRepository
    ) {
        self.mockRepository = mockRepository
        self.movieRepository = movieRepository
    }

    func fetchCategories(
        completion: @escaping (Result<[MovieCategory], Error>) -> Void
    ) {
        switch AppConfiguration.dataSource {

        case .mock:
            mockRepository.fetchCategories(completion: completion)

        case .remote:
            fetchRemoteCategories(completion: completion)
        }
    }

    private func fetchRemoteCategories(
        completion: @escaping (Result<[MovieCategory], Error>) -> Void
    ) {
        let categories = MovieCategory.allCategories
        let group = DispatchGroup()

        var resultCategories: [MovieCategory] = []
        var requestError: Error?

        for category in categories {
            group.enter()

            movieRepository.fetchMovies(for: category, page: 1) { result in
                switch result {
                case .success(let movies):
                    var updatedCategory = category
                    updatedCategory.movies = movies
                    resultCategories.append(updatedCategory)

                case .failure(let error):
                    requestError = error
                }
                group.leave()
            }
        }

        group.notify(queue: .main) {
            if let error = requestError {
                completion(.failure(error))
            } else {
                completion(.success(resultCategories))
            }
        }
    }
}

