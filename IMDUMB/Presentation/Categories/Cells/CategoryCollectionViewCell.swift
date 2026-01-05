//
//  CategoryCollectionViewCell.swift
//  IMDUMB
//
//  Created by Ronald Paz Aguilar on 4/01/26.
//

import UIKit

final class CategoryCollectionViewCell: UICollectionViewCell {

    @IBOutlet private weak var titleLabel: UILabel!
    @IBOutlet var tableView: UITableView!
    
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

        tableView.register(
            UITableViewCell.self,
            forCellReuseIdentifier: "MovieCell"
        )
    }


    func configure(with category: MovieCategory) {
        titleLabel.text = category.title
        movies = category.movies
        tableView.reloadData()
    }
}

extension CategoryCollectionViewCell: UITableViewDataSource, UITableViewDelegate {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        movies.count
    }

    func tableView(
        _ tableView: UITableView,
        cellForRowAt indexPath: IndexPath
    ) -> UITableViewCell {

        let cell = tableView.dequeueReusableCell(
            withIdentifier: "MovieCell",
            for: indexPath
        )

        let movie = movies[indexPath.row]
        cell.textLabel?.numberOfLines = 2
        cell.textLabel?.text = movie.title
        cell.detailTextLabel?.text = "⭐️ \(movie.voteAverage)"

        return cell
    }
}
