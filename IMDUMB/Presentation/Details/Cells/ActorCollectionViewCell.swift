//
//  ActorCollectionViewCell.swift
//  IMDUMB
//
//  Created by Ronald Paz Aguilar on 5/01/26.
//

import UIKit

final class ActorCollectionViewCell: UICollectionViewCell {

    @IBOutlet private weak var imageView: UIImageView!
    @IBOutlet private weak var nameLabel: UILabel!
    @IBOutlet private weak var roleLabel: UILabel!

    override func awakeFromNib() {
        super.awakeFromNib()
        imageView.layer.cornerRadius = 30
        imageView.clipsToBounds = true
    }

    func configure(with actor: Actor) {
        nameLabel.text = actor.name
        roleLabel.text = actor.character

        if let url = actor.profileURL {
            imageView.loadImage(from: url.absoluteString)
        } else {
            imageView.image = UIImage(systemName: "person.crop.circle")
        }
    }
}
