//
//  CategoriesViewController.swift
//  IMDUMB
//
//  Created by Ronald Paz Aguilar on 4/01/26.
//

import UIKit

final class CategoriesViewController: UIViewController {

    @IBOutlet private weak var titleLabel: UILabel!
    @IBOutlet private weak var collectionView: UICollectionView!

    // MARK: - Properties
    private var categories: [MovieCategory] = []
    private var presenter: CategoriesPresenter!

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupCollectionView()
        setupPresenter()
        presenter.onViewDidLoad()
    }

    private func setupUI() {
        view.backgroundColor = .white
        titleLabel.text = "Categorias"
        titleLabel.textAlignment = .center
        titleLabel.font = .systemFont(ofSize: 24, weight: .bold)
    }
    
    private func setupCollectionView() {
        let nib = UINib(
            nibName: "CategoryCollectionViewCell",
            bundle: nil
        )

        collectionView.register(
            nib,
            forCellWithReuseIdentifier: "CategoryCollectionViewCell"
        )

        collectionView.dataSource = self
        collectionView.delegate = self
    }
    
    private func setupPresenter() {
        let mockRepo = CategoriesRepositoryMock()
        let movieRepo = MovieRepositoryImpl()

        let facade = CategoriesRepositoryFacade(
            mockRepository: mockRepo,
            movieRepository: movieRepo
        )

        let useCase = GetCategoriesUseCase(repository: facade)
        presenter = CategoriesPresenter(view: self, useCase: useCase)
    }
    
    private func navigateToMovieDetail(movieId: Int) {
        let vc = MovieDetailViewController(movieId: movieId)
        navigationController?.pushViewController(vc, animated: true)
    }

}

extension CategoriesViewController: CategoryCollectionViewCellDelegate {

    func categoryCell(
        _ cell: CategoryCollectionViewCell,
        didSelect movie: Movie
    ) {
        print("TAP EN:", movie.title)
        navigateToMovieDetail(movieId: movie.id)
    }
}
    
extension CategoriesViewController: UICollectionViewDataSource {

    func collectionView(
        _ collectionView: UICollectionView,
        numberOfItemsInSection section: Int
    ) -> Int {
        categories.count
    }

    func collectionView(
        _ collectionView: UICollectionView,
        cellForItemAt indexPath: IndexPath
    ) -> UICollectionViewCell {

        let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: "CategoryCollectionViewCell",
            for: indexPath
        ) as! CategoryCollectionViewCell

        let category = categories[indexPath.item]
        cell.configure(with: category)

        cell.delegate = self
        
        return cell
    }
}

extension CategoriesViewController: UICollectionViewDelegateFlowLayout {

    func collectionView(
        _ collectionView: UICollectionView,
        layout collectionViewLayout: UICollectionViewLayout,
        sizeForItemAt indexPath: IndexPath
    ) -> CGSize {

        CGSize(
            width: collectionView.bounds.width,
            height: 360
        )
    }
}

extension CategoriesViewController: CategoriesView {

    func showCategories(_ categories: [MovieCategory]) {
        self.categories = categories
        collectionView.reloadData()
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

