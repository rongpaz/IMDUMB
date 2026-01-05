//
//  CategoriesRepositoryMock.swift
//  IMDUMB
//
//  Created by Ronald Paz Aguilar on 4/01/26.
//

final class CategoriesRepositoryMock: CategoriesRepository {

    private let categoriesStore = MockCategoriesDataStore()
    private let moviesStore = MockMoviesDataStore()

    func fetchCategories(
        completion: @escaping (Result<[MovieCategory], Error>) -> Void
    ) {
        let categories = categoriesStore.getCategories().map { category in
            var copy = category
            copy.movies = moviesStore.getMovies(for: category)
            return copy
        }

        completion(.success(categories))
    }
}


