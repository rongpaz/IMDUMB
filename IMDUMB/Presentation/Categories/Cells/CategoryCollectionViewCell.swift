//
//  CategoryCollectionViewCell.swift
//  IMDUMB
//
//  Created by Ronald Paz Aguilar on 4/01/26.
//

import UIKit

protocol CategoryCollectionViewCellDelegate: AnyObject {
    func categoryCell(
        _ cell: CategoryCollectionViewCell,
        didSelect movie: Movie
    )
}

final class CategoryCollectionViewCell: UICollectionViewCell {

    @IBOutlet private weak var titleLabel: UILabel!
    @IBOutlet var tableView: UITableView!
    
    weak var delegate: CategoryCollectionViewCellDelegate?

    private var movies: [Movie] = []

    override func awakeFromNib() {
        super.awakeFromNib()
        setupTableView()
    }

    private func setupTableView() {
        tableView.dataSource = self
        tableView.delegate = self
        tableView.isScrollEnabled = false
        tableView.rowHeight = UITableView.automaticDimension
        tableView.estimatedRowHeight = 60
        tableView.tableFooterView = UIView()

        let nib = UINib(
            nibName: "MovieTableViewCell",
            bundle: nil
        )

        tableView.register(
            nib,
            forCellReuseIdentifier: "MovieTableViewCell"
        )

    }

    func configure(with category: MovieCategory) {
        titleLabel.text = category.title
        movies = category.movies
        tableView.reloadData()
    }
}

extension CategoryCollectionViewCell: UITableViewDataSource, UITableViewDelegate {

    func tableView(
        _ tableView: UITableView,
        numberOfRowsInSection section: Int
    ) -> Int {
        movies.count
    }

    func tableView(
        _ tableView: UITableView,
        cellForRowAt indexPath: IndexPath
    ) -> UITableViewCell {

        let cell = tableView.dequeueReusableCell(
            withIdentifier: "MovieTableViewCell",
            for: indexPath
        ) as! MovieTableViewCell

        cell.configure(with: movies[indexPath.row])
        return cell
    }

    func tableView(
        _ tableView: UITableView,
        didSelectRowAt indexPath: IndexPath
    ) {
        let movie = movies[indexPath.row]
        print(movie )
        delegate?.categoryCell(self, didSelect: movie)
    }
}

