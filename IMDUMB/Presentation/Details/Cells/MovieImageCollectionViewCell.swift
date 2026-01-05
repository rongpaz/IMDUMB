//
//  MovieImageCollectionViewCell.swift
//  IMDUMB
//
//  Created by Ronald Paz Aguilar on 5/01/26.
//

import UIKit

final class MovieImageCollectionViewCell: UICollectionViewCell {

    @IBOutlet private weak var imageView: UIImageView!

    func configure(with imagePath: String) {
        let fullURL = "https://image.tmdb.org/t/p/w780\(imagePath)"
        imageView.loadImage(from: fullURL)
    }
}

// SOLID - Single Responsibility: Image loading isolated in extension
extension UIImageView {

    func loadImage(from urlString: String) {
        guard let url = URL(string: urlString) else { return }

        URLSession.shared.dataTask(with: url) { data, _, _ in
            guard let data else { return }
            DispatchQueue.main.async {
                self.image = UIImage(data: data)
            }
        }.resume()
    }
}
