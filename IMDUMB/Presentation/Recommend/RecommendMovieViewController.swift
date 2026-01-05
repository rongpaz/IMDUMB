//
//  RecommendMovieViewController.swift
//  IMDUMB
//
//  Created by Ronald Paz Aguilar on 5/01/26.
//

import UIKit

final class RecommendMovieViewController: UIViewController {

    @IBOutlet private weak var movieTextLabel: UILabel!
    @IBOutlet private weak var commentTextView: UITextView!
    @IBOutlet private weak var confirmButton: UIButton!

    private let movieDescription: String

    init(movieDescription: String) {
        self.movieDescription = movieDescription
        super.init(nibName: "RecommendMovieViewController", bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }

    private func setupUI() {
        movieTextLabel.text = movieDescription

        commentTextView.layer.cornerRadius = 8
        commentTextView.layer.borderWidth = 1
        commentTextView.layer.borderColor = UIColor.systemGray4.cgColor
        
        confirmButton.setTitle("Confirmar", for: .normal)
        confirmButton.titleLabel?.numberOfLines = 1
        confirmButton.titleLabel?.adjustsFontSizeToFitWidth = true
        confirmButton.titleLabel?.minimumScaleFactor = 0.8
    }
    
    @IBAction func didTapConfirm(_ sender: UIButton) {
        let comment = commentTextView.text.trimmingCharacters(in: .whitespacesAndNewlines)

        guard !comment.isEmpty else {
            showAlert(
                title: "Comentario vacío",
                message: "Por favor escribe un comentario para recomendar la película."
            )
            return
        }

        guard comment.count >= 5 else {
            showAlert(
                title: "Comentario muy corto",
                message: "El comentario debe tener al menos 5 caracteres."
            )
            return
        }

        showSuccessAndDismiss()
    }
    
    private func showAlert(title: String, message: String) {
        let alert = UIAlertController(
            title: title,
            message: message,
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
    
    private func showSuccessAndDismiss() {
        let alert = UIAlertController(
            title: "¡Recomendación enviada!",
            message: "Gracias por recomendar esta película 🎬",
            preferredStyle: .alert
        )

        alert.addAction(
            UIAlertAction(title: "OK", style: .default) { [weak self] _ in
                self?.dismiss(animated: true)
            }
        )

        present(alert, animated: true)
    }


}
