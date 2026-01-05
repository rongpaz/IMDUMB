//
//  SplashPresenter.swift
//  IMDUMB
//
//  Created by Ronald Paz Aguilar on 3/01/26.
//

import UIKit

protocol SplashView: AnyObject {
    func showLoading()
    func hideLoading()
    func navigateToHome()
    func showError(_ message: String)
}

final class SplashPresenter {

    private weak var view: SplashView?
    private let useCase: SplashUseCase

    init(view: SplashView, useCase: SplashUseCase) {
        self.view = view
        self.useCase = useCase
    }

    func onViewDidLoad() {
        view?.showLoading()

        useCase.loadInitialData { [weak self] result in
            DispatchQueue.main.async {
                self?.view?.hideLoading()

                switch result {
                case .success:
                    self?.view?.navigateToHome()
                case .failure(let error):
                    self?.view?.showError(error.localizedDescription)
                }
            }
        }
       
    }
}
