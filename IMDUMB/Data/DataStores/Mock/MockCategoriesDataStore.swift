//
//  MockCategoriesDataStore.swift
//  IMDUMB
//
//  Created by Ronald Paz Aguilar on 4/01/26.
//

final class MockCategoriesDataStore {

    func getCategories() -> [MovieCategory] {
        MovieCategory.allCategories
    }
}
