//
//  MovieDetailViewController.swift
//  IMDUMB
//
//  Created by Ronald Paz Aguilar on 5/01/26.
//

import UIKit

final class MovieDetailViewController: UIViewController {

    @IBOutlet private weak var titleLabel: UILabel!
    @IBOutlet private weak var ratingLabel: UILabel!
    @IBOutlet private weak var overviewLabel: UILabel!
    @IBOutlet private weak var recommendButton: UIButton!
    @IBOutlet private weak var activityIndicator: UIActivityIndicatorView!
    @IBOutlet private weak var imagesCollectionView: UICollectionView!
    @IBOutlet private weak var pageControl: UIPageControl!
    @IBOutlet private weak var actorCollectionView: UICollectionView!
    
    private let movieId: Int
    private var presenter: MovieDetailPresenter!
    private var imagePaths: [String] = []
    private var actorCast: [Actor] = []

    init(movieId: Int) {
        self.movieId = movieId
        super.init(nibName: "MovieDetailViewController", bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupPresenter()
        presenter.onViewDidLoad()
        setupCarousel()
        setupActorCollectionView() 
    }

    private func setupUI() {
        activityIndicator.hidesWhenStopped = true
    }

    private func setupPresenter() {
        let repository = MovieRepositoryImpl()
        presenter = MovieDetailPresenter(
            view: self,
            movieId: movieId,
            repository: repository
        )
    }
    
    private func setupCarousel() {
        
        let nib = UINib(
            nibName: "MovieImageCollectionViewCell",
            bundle: nil
        )

        imagesCollectionView.register(
            nib,
            forCellWithReuseIdentifier: "MovieImageCollectionViewCell"
        )

        imagesCollectionView.dataSource = self
        imagesCollectionView.delegate = self
        imagesCollectionView.isPagingEnabled = true
        imagesCollectionView.decelerationRate = .fast

        if let layout = imagesCollectionView.collectionViewLayout as? UICollectionViewFlowLayout {
            layout.scrollDirection = .horizontal
            layout.minimumLineSpacing = 0
            layout.minimumInteritemSpacing = 0
            layout.sectionInset = .zero
        }
    }
    
    func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {
        let page = Int(scrollView.contentOffset.x / scrollView.frame.width)
        pageControl.currentPage = page
    }

    private func setupActorCollectionView() {
        let nib = UINib(
            nibName: "ActorCollectionViewCell",
            bundle: nil
        )

        actorCollectionView.register(
            nib,
            forCellWithReuseIdentifier: "ActorCollectionViewCell"
        )

        actorCollectionView.dataSource = self
        actorCollectionView.delegate = self
        
        if let layout = actorCollectionView.collectionViewLayout as? UICollectionViewFlowLayout {
            layout.scrollDirection = .horizontal
            layout.minimumLineSpacing = 8
        }

    }

    @IBAction func recommendTapped(_ sender: UIButton) {
        let vc = RecommendMovieViewController(
            movieDescription: overviewLabel.text ?? ""
        )

        vc.modalPresentationStyle = .pageSheet

        if let sheet = vc.sheetPresentationController {
            sheet.detents = [.large()]
            sheet.prefersGrabberVisible = true
            sheet.preferredCornerRadius = 16
        }

        present(vc, animated: true)
    }

    
}

extension MovieDetailViewController: MovieDetailView {

    func showLoading() {
        activityIndicator.startAnimating()
    }

    func hideLoading() {
        activityIndicator.stopAnimating()
    }

    func showMovieDetail(_ movie: MovieDetail) {
        titleLabel.text = movie.title
        ratingLabel.text = "⭐️ \(movie.voteAverage)"
        overviewLabel.text = movie.overview
        
        imagePaths = movie.images
        print("Images count:", movie.images.count)

        pageControl.numberOfPages = imagePaths.count
        imagesCollectionView.reloadData()
        
        recommendButton.setTitle("Recomendar", for: .normal)
        recommendButton.titleLabel?.numberOfLines = 1
        recommendButton.titleLabel?.adjustsFontSizeToFitWidth = true
        recommendButton.titleLabel?.minimumScaleFactor = 0.8

        actorCast = movie.cast
        actorCollectionView.reloadData()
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

extension MovieDetailViewController: UICollectionViewDataSource {

    func collectionView(
        _ collectionView: UICollectionView,
        numberOfItemsInSection section: Int
    ) -> Int {
        if collectionView == imagesCollectionView {
            return imagePaths.count
        } else if collectionView == actorCollectionView {
            return actorCast.count
        }

        return 0
    }

    func collectionView(
        _ collectionView: UICollectionView,
        cellForItemAt indexPath: IndexPath
    ) -> UICollectionViewCell {

        if collectionView == imagesCollectionView {
            let cell = collectionView.dequeueReusableCell(
                withReuseIdentifier: "MovieImageCollectionViewCell",
                for: indexPath
            ) as! MovieImageCollectionViewCell

            cell.configure(with: imagePaths[indexPath.item])
            return cell

        } else {
            let cell = collectionView.dequeueReusableCell(
                withReuseIdentifier: "ActorCollectionViewCell",
                for: indexPath
            ) as! ActorCollectionViewCell

            cell.configure(with: actorCast[indexPath.item])
            return cell
        }
    }
}

extension MovieDetailViewController: UICollectionViewDelegateFlowLayout {

    func collectionView(
        _ collectionView: UICollectionView,
        layout collectionViewLayout: UICollectionViewLayout,
        sizeForItemAt indexPath: IndexPath
    ) -> CGSize {
        if collectionView == imagesCollectionView {
            return CGSize(
                width: collectionView.bounds.width,
                height: collectionView.bounds.height
            )
        } else {
            return CGSize(
                width: 100,
                height: collectionView.bounds.height
            )
        }
    }
}
