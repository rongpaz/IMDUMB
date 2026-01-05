//
//  MovieTableViewCell.swift
//  IMDUMB
//
//  Created by Ronald Paz Aguilar on 5/01/26.
//

import UIKit

final class MovieTableViewCell: UITableViewCell {

    @IBOutlet private weak var posterImageView: UIImageView!
    @IBOutlet private weak var titleLabel: UILabel!
    @IBOutlet private weak var ratingLabel: UILabel!
    @IBOutlet private weak var yearLabel: UILabel!

    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
        posterImageView.layer.cornerRadius = 8
        posterImageView.clipsToBounds = true
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        posterImageView.image = UIImage(systemName: "film")
    }

    func configure(with movie: Movie) {
        titleLabel.text = movie.title
        ratingLabel.text = "⭐️ \(movie.voteAverage)"

        if let date = movie.releaseDate {
            yearLabel.text = String(date.prefix(4))
        } else {
            yearLabel.text = "-"
        }

        posterImageView.image = UIImage(systemName: "film")

        if let url = movie.posterURL {
            loadImage(from: url)
        }
    }
    
    private func loadImage(from url: URL) {

        if let cachedImage = ImageCache.shared.image(for: url) {
            posterImageView.image = cachedImage
            return
        }

        URLSession.shared.dataTask(with: url) { [weak self] data, _, error in
            guard
                let self = self,
                let data = data,
                error == nil,
                let image = UIImage(data: data)
            else { return }

            ImageCache.shared.save(image, for: url)

            DispatchQueue.main.async {
                self.posterImageView.image = image
            }
        }.resume()
    }


}
