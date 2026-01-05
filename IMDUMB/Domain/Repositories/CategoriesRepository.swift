//
//  CategoriesRepository.swift
//  IMDUMB
//
//  Created by Ronald Paz Aguilar on 4/01/26.
//

protocol CategoriesRepository {
    func fetchCategories(completion: @escaping (Result<[MovieCategory], Error>) -> Void)
}
