//
//  GetCategoriesUseCase.swift
//  IMDUMB
//
//  Created by Ronald Paz Aguilar on 4/01/26.
//

final class GetCategoriesUseCase {

    private let repository: CategoriesRepository

    init(repository: CategoriesRepository) {
        self.repository = repository
    }

    func execute(
        completion: @escaping (Result<[MovieCategory], Error>) -> Void
    ) {
        repository.fetchCategories(completion: completion)
    }
}
