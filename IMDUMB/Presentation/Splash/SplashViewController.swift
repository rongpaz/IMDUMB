//
//  SplashViewController.swift
//  IMDUMB
//
//  Created by Ronald Paz Aguilar on 3/01/26.
//

import UIKit

final class SplashViewController: UIViewController {

    @IBOutlet private weak var activityIndicator: UIActivityIndicatorView!

    private var presenter: SplashPresenter!

    override func viewDidLoad() {
        super.viewDidLoad()
        setup()
        presenter.onViewDidLoad()
    }

    private func setup() {
        let repository = AppConfigRepositoryImpl()
        let useCase = SplashUseCase(repository: repository)
        presenter = SplashPresenter(view: self, useCase: useCase)
    }
}

extension SplashViewController: SplashView {

    func showLoading() {
        activityIndicator.startAnimating()
    }

    func hideLoading() {
        activityIndicator.stopAnimating()
    }

    func navigateToHome() {
        // Luego aquí navegamos a Categorías
        let categoriesVC = CategoriesViewController(
            nibName: "CategoriesViewController",
            bundle: nil
        )

        categoriesVC.modalPresentationStyle = .fullScreen
        present(categoriesVC, animated: true)
    }

    func showError(_ message: String) {
        let alert = UIAlertController(
            title: "Error",
            message: message,
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}
