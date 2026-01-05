//
//  MovieDetailPresenter.swift
//  IMDUMB
//
//  Created by Ronald Paz Aguilar on 5/01/26.
//

import UIKit

protocol MovieDetailView: AnyObject {
    func showLoading()
    func hideLoading()
    func showMovieDetail(_ movie: MovieDetail)
    func showError(_ message: String)
}

final class MovieDetailPresenter {

    private weak var view: MovieDetailView?
    private let movieId: Int
    private let repository: MovieRepository

    init(
        view: MovieDetailView,
        movieId: Int,
        repository: MovieRepository
    ) {
        self.view = view
        self.movieId = movieId
        self.repository = repository
    }

    func onViewDidLoad() {
        view?.showLoading()

        repository.fetchMovieDetail(movieId: movieId) { [weak self] result in
            DispatchQueue.main.async {
                self?.view?.hideLoading()

                switch result {
                case .success(let detail):
                    self?.view?.showMovieDetail(detail)

                case .failure(let error):
                    self?.view?.showError(error.localizedDescription)
                }
            }
        }
    }
}
