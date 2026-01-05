//
//  CategoriesPresenter.swift
//  IMDUMB
//
//  Created by Ronald Paz Aguilar on 4/01/26.
//

import UIKit

protocol CategoriesView: AnyObject {
    func showCategories(_ categories: [MovieCategory])
    func showError(_ message: String)
}

final class CategoriesPresenter {

    private weak var view: CategoriesView?
    private let useCase: GetCategoriesUseCase

    init(view: CategoriesView, useCase: GetCategoriesUseCase) {
        self.view = view
        self.useCase = useCase
    }

    func onViewDidLoad() {
        useCase.execute { [weak self] result in
            switch result {
            case .success(let categories):
                print("CATEGORIES FROM API:")
                categories.forEach {
                    print($0.title, "→", $0.movies.count)
                }
                self?.view?.showCategories(categories)

            case .failure(let error):
                self?.view?.showError(error.localizedDescription)
            }
        }
    }

}
