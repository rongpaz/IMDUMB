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
            DispatchQueue.main.async {
                switch result {
                case .success(let categories):
                    self?.view?.showCategories(categories)
                case .failure(let error):
                    self?.view?.showError(error.localizedDescription)
                }
            }
        }
    }
}
